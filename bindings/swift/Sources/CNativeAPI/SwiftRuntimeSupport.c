#include "include/swift_runtime_support.h"

#include <stdlib.h>

#if defined(__APPLE__)

#include <CoreFoundation/CoreFoundation.h>
#include <TargetConditionals.h>

typedef struct NativeSwiftTimerBox {
  void (*callback)(void*);
  void* user_data;
  void (*release_user_data)(void*);
} NativeSwiftTimerBox;

static void NativeSwiftTimerRelease(const void* info) {
  NativeSwiftTimerBox* box = (NativeSwiftTimerBox*)info;
  if (!box) return;
  if (box->release_user_data) {
    box->release_user_data(box->user_data);
  }
  free(box);
}

static void NativeSwiftTimerCallout(CFRunLoopTimerRef timer, void* info) {
  (void)timer;
  NativeSwiftTimerBox* box = (NativeSwiftTimerBox*)info;
  if (box && box->callback) {
    box->callback(box->user_data);
  }
}

void native_swift_install_main_queue(void) {
  // AppKit/UIKit's main CFRunLoop already services DispatchQueue.main.
}

uintptr_t native_swift_timer_start(uint32_t milliseconds,
                                   void (*callback)(void* user_data),
                                   void* user_data,
                                   void (*release_user_data)(void* user_data)) {
  if (!callback) {
    if (release_user_data) release_user_data(user_data);
    return 0;
  }
  NativeSwiftTimerBox* box = (NativeSwiftTimerBox*)malloc(sizeof(NativeSwiftTimerBox));
  if (!box) {
    if (release_user_data) release_user_data(user_data);
    return 0;
  }
  box->callback = callback;
  box->user_data = user_data;
  box->release_user_data = release_user_data;

  CFRunLoopTimerContext context = {0, box, NULL, NativeSwiftTimerRelease, NULL};
  const CFTimeInterval interval = (milliseconds > 0 ? (double)milliseconds : 1.0) / 1000.0;
  CFRunLoopTimerRef timer = CFRunLoopTimerCreate(
      kCFAllocatorDefault, CFAbsoluteTimeGetCurrent() + interval, interval, 0, 0,
      NativeSwiftTimerCallout, &context);
  if (!timer) {
    NativeSwiftTimerRelease(box);
    return 0;
  }

  CFRunLoopRef main_loop = CFRunLoopGetMain();
  CFRunLoopAddTimer(main_loop, timer, kCFRunLoopCommonModes);
#if defined(TARGET_OS_IPHONE) && TARGET_OS_IPHONE
  CFRunLoopAddTimer(main_loop, timer, CFSTR("UITrackingRunLoopMode"));
#else
  CFRunLoopAddTimer(main_loop, timer, CFSTR("NSEventTrackingRunLoopMode"));
#endif
  return (uintptr_t)timer;
}

void native_swift_timer_stop(uintptr_t timer_id) {
  if (timer_id == 0) return;
  CFRunLoopTimerRef timer = (CFRunLoopTimerRef)timer_id;
  CFRunLoopTimerInvalidate(timer);
  CFRelease(timer);
}

#elif defined(_WIN32)

#ifndef WIN32_LEAN_AND_MEAN
#define WIN32_LEAN_AND_MEAN
#endif
#include <process.h>
#include <windows.h>

enum {
  kMsgDrainMainQueue = WM_APP + 1,
  kMsgStopTimer = WM_APP + 2,
  kFallbackPollTimerId = 1,
};

typedef void (*DispatchMainDrainFn)(void*);
typedef HANDLE (*DispatchMainHandleFn)(void);

typedef struct WinTimerEntry {
  UINT_PTR id;
  void (*callback)(void*);
  void* user_data;
  void (*release_user_data)(void*);
  int in_callback;
  int stopped;
  int high_res;
  struct WinTimerEntry* next;
} WinTimerEntry;

typedef UINT(WINAPI* WinMmPeriodFn)(UINT);
static WinMmPeriodFn g_time_begin_period = NULL;
static WinMmPeriodFn g_time_end_period = NULL;
static int g_winmm_loaded = 0;
static int g_high_res_timer_count = 0;

static void EnsureWinMmLoaded(void) {
  if (g_winmm_loaded) return;
  g_winmm_loaded = 1;
  HMODULE mod = LoadLibraryW(L"winmm.dll");
  if (!mod) return;
  g_time_begin_period = (WinMmPeriodFn)GetProcAddress(mod, "timeBeginPeriod");
  g_time_end_period = (WinMmPeriodFn)GetProcAddress(mod, "timeEndPeriod");
}

static void AcquireHighResTimerPeriod(void) {
  if (g_high_res_timer_count++ == 0) {
    EnsureWinMmLoaded();
    if (g_time_begin_period) {
      g_time_begin_period(1);
    }
  }
}

static void ReleaseHighResTimerPeriod(void) {
  if (g_high_res_timer_count > 0 && --g_high_res_timer_count == 0) {
    if (g_time_end_period) {
      g_time_end_period(1);
    }
  }
}

static HWND g_pump_hwnd = NULL;
static DWORD g_pump_thread_id = 0;
static LONG g_main_queue_installed = 0;
static DispatchMainDrainFn g_drain_main_queue = NULL;
static HANDLE g_main_queue_handle = NULL;
static HANDLE g_drain_ack_event = NULL;
static UINT_PTR g_next_timer_id = 100;
static WinTimerEntry* g_timers = NULL;

static void FreeWinTimerEntry(WinTimerEntry* entry) {
  if (!entry) return;
  if (entry->high_res) {
    entry->high_res = 0;
    ReleaseHighResTimerPeriod();
  }
  if (entry->release_user_data) {
    entry->release_user_data(entry->user_data);
  }
  free(entry);
}

static void StopWinTimerOnUiThread(UINT_PTR id) {
  WinTimerEntry** prev = &g_timers;
  while (*prev) {
    WinTimerEntry* current = *prev;
    if (current->id == id) {
      if (g_pump_hwnd) {
        KillTimer(g_pump_hwnd, id);
      }
      if (current->in_callback) {
        current->stopped = 1;
      } else {
        *prev = current->next;
        FreeWinTimerEntry(current);
      }
      return;
    }
    prev = &current->next;
  }
}

static LRESULT CALLBACK SwiftPumpWndProc(HWND hwnd, UINT msg, WPARAM wparam, LPARAM lparam) {
  switch (msg) {
    case kMsgDrainMainQueue:
      if (g_drain_main_queue) {
        g_drain_main_queue(NULL);
      }
      if (wparam == 1 && g_drain_ack_event) {
        SetEvent(g_drain_ack_event);
      }
      return 0;

    case kMsgStopTimer:
      StopWinTimerOnUiThread((UINT_PTR)wparam);
      return 0;

    case WM_TIMER: {
      if (wparam == kFallbackPollTimerId) {
        if (g_drain_main_queue) {
          g_drain_main_queue(NULL);
        }
        return 0;
      }
      for (WinTimerEntry* entry = g_timers; entry != NULL; entry = entry->next) {
        if (entry->id == (UINT_PTR)wparam) {
          if (!entry->stopped && entry->callback) {
            entry->in_callback = 1;
            entry->callback(entry->user_data);
            entry->in_callback = 0;
          }
          if (entry->stopped) {
            StopWinTimerOnUiThread(entry->id);
          }
          return 0;
        }
      }
      return 0;
    }
  }
  return DefWindowProcW(hwnd, msg, wparam, lparam);
}

static HWND EnsurePumpWindowOnUiThread(void) {
  if (g_pump_hwnd && IsWindow(g_pump_hwnd)) {
    return g_pump_hwnd;
  }
  static ATOM class_atom = 0;
  HINSTANCE instance = GetModuleHandleW(NULL);
  if (!class_atom) {
    WNDCLASSEXW wc;
    ZeroMemory(&wc, sizeof(wc));
    wc.cbSize = sizeof(wc);
    wc.lpfnWndProc = SwiftPumpWndProc;
    wc.hInstance = instance;
    wc.lpszClassName = L"NativeAPISwiftRuntimePump";
    class_atom = RegisterClassExW(&wc);
  }
  g_pump_thread_id = GetCurrentThreadId();
  g_pump_hwnd = CreateWindowExW(0, L"NativeAPISwiftRuntimePump", L"", 0, 0, 0, 0, 0,
                                HWND_MESSAGE, NULL, instance, NULL);
  return g_pump_hwnd;
}

static unsigned __stdcall MainQueueWaitThread(void* unused) {
  (void)unused;
  for (;;) {
    if (WaitForSingleObject(g_main_queue_handle, INFINITE) != WAIT_OBJECT_0) {
      break;
    }
    HWND hwnd = g_pump_hwnd;
    if (!hwnd || !PostMessageW(hwnd, kMsgDrainMainQueue, 1, 0)) {
      break;
    }
    if (WaitForSingleObject(g_drain_ack_event, INFINITE) != WAIT_OBJECT_0) {
      break;
    }
  }
  return 0;
}

void native_swift_install_main_queue(void) {
  HWND hwnd = EnsurePumpWindowOnUiThread();
  if (!hwnd) return;
  if (InterlockedCompareExchange(&g_main_queue_installed, 1, 0) != 0) {
    PostMessageW(hwnd, kMsgDrainMainQueue, 0, 0);
    return;
  }

  HMODULE dispatch_mod = GetModuleHandleW(L"dispatch.dll");
  if (!dispatch_mod) {
    dispatch_mod = LoadLibraryW(L"dispatch.dll");
  }
  if (!dispatch_mod) return;

  g_drain_main_queue =
      (DispatchMainDrainFn)GetProcAddress(dispatch_mod, "_dispatch_main_queue_callback_4CF");
  if (!g_drain_main_queue) return;

  // Drain any blocks queued before the UI loop started as soon as pumping begins.
  PostMessageW(hwnd, kMsgDrainMainQueue, 0, 0);

  DispatchMainHandleFn get_handle =
      (DispatchMainHandleFn)GetProcAddress(dispatch_mod, "_dispatch_get_main_queue_handle_4CF");
  HANDLE handle = get_handle ? get_handle() : NULL;
  if (handle && handle != INVALID_HANDLE_VALUE) {
    g_main_queue_handle = handle;
    g_drain_ack_event = CreateEventW(NULL, FALSE, FALSE, NULL);
    if (g_drain_ack_event) {
      uintptr_t thread = _beginthreadex(NULL, 0, MainQueueWaitThread, NULL, 0, NULL);
      if (thread != 0) {
        CloseHandle((HANDLE)thread);
        return;
      }
      CloseHandle(g_drain_ack_event);
      g_drain_ack_event = NULL;
    }
  }

  // Fallback only if libdispatch did not expose a waitable main-queue handle.
  SetTimer(hwnd, kFallbackPollTimerId, 16, NULL);
}

uintptr_t native_swift_timer_start(uint32_t milliseconds,
                                   void (*callback)(void* user_data),
                                   void* user_data,
                                   void (*release_user_data)(void* user_data)) {
  if (!callback) {
    if (release_user_data) release_user_data(user_data);
    return 0;
  }
  HWND hwnd = EnsurePumpWindowOnUiThread();
  if (!hwnd) {
    if (release_user_data) release_user_data(user_data);
    return 0;
  }
  WinTimerEntry* entry = (WinTimerEntry*)calloc(1, sizeof(WinTimerEntry));
  if (!entry) {
    if (release_user_data) release_user_data(user_data);
    return 0;
  }
  UINT_PTR id = ++g_next_timer_id;
  if (id <= kFallbackPollTimerId) {
    id = ++g_next_timer_id;
  }
  const UINT elapse = milliseconds > 0 ? (UINT)milliseconds : 1u;
  const int high_res = (elapse <= 32u) ? 1 : 0;
  if (high_res) {
    AcquireHighResTimerPeriod();
  }
  if (SetTimer(hwnd, id, elapse, NULL) == 0) {
    if (high_res) {
      ReleaseHighResTimerPeriod();
    }
    free(entry);
    if (release_user_data) release_user_data(user_data);
    return 0;
  }
  entry->id = id;
  entry->callback = callback;
  entry->user_data = user_data;
  entry->release_user_data = release_user_data;
  entry->high_res = high_res;
  entry->next = g_timers;
  g_timers = entry;
  return (uintptr_t)id;
}

void native_swift_timer_stop(uintptr_t timer_id) {
  if (timer_id == 0 || !g_pump_hwnd) return;
  if (GetCurrentThreadId() == g_pump_thread_id) {
    StopWinTimerOnUiThread((UINT_PTR)timer_id);
  } else {
    PostMessageW(g_pump_hwnd, kMsgStopTimer, (WPARAM)timer_id, 0);
  }
}

#elif defined(__linux__) && !defined(__OHOS__) && !defined(__ANDROID__)

#include <dlfcn.h>
#include <errno.h>
#include <glib.h>
#include <gtk/gtk.h>
#include <pthread.h>
#include <unistd.h>

typedef int (*DispatchMainPortFn)(void);
typedef void (*DispatchMainDrainFn)(void*);

typedef struct GlibTimerBox {
  void (*callback)(void*);
  void* user_data;
  void (*release_user_data)(void*);
} GlibTimerBox;

static pthread_once_t g_linux_main_queue_once = PTHREAD_ONCE_INIT;
static DispatchMainDrainFn g_linux_drain_main_queue = NULL;

static gboolean OnLinuxMainQueueReady(GIOChannel* channel, GIOCondition condition, gpointer data) {
  (void)condition;
  (void)data;
  int fd = g_io_channel_unix_get_fd(channel);
  uint64_t wakeup = 0;
  ssize_t count = 0;
  do {
    count = read(fd, &wakeup, sizeof(wakeup));
  } while (count < 0 && errno == EINTR);
  if (g_linux_drain_main_queue) {
    g_linux_drain_main_queue(NULL);
  }
  return G_SOURCE_CONTINUE;
}

static void InstallLinuxMainQueueOnce(void) {
  DispatchMainPortFn get_port =
      (DispatchMainPortFn)dlsym(RTLD_DEFAULT, "_dispatch_get_main_queue_port_4CF");
  g_linux_drain_main_queue =
      (DispatchMainDrainFn)dlsym(RTLD_DEFAULT, "_dispatch_main_queue_callback_4CF");
  if (!get_port || !g_linux_drain_main_queue) return;

  int fd = get_port();
  if (fd < 0) return;

  GIOChannel* channel = g_io_channel_unix_new(fd);
  if (!channel) return;
  g_io_channel_set_encoding(channel, NULL, NULL);
  g_io_channel_set_buffered(channel, FALSE);
  g_io_add_watch(channel, G_IO_IN, OnLinuxMainQueueReady, NULL);
  g_io_channel_unref(channel);
  g_linux_drain_main_queue(NULL);
}

void native_swift_install_main_queue(void) {
  pthread_once(&g_linux_main_queue_once, InstallLinuxMainQueueOnce);
}

static gboolean OnGlibTimerTick(gpointer data) {
  GlibTimerBox* box = (GlibTimerBox*)data;
  if (box && box->callback) {
    box->callback(box->user_data);
  }
  return G_SOURCE_CONTINUE;
}

static void FreeGlibTimerBox(gpointer data) {
  GlibTimerBox* box = (GlibTimerBox*)data;
  if (!box) return;
  if (box->release_user_data) {
    box->release_user_data(box->user_data);
  }
  g_free(box);
}

uintptr_t native_swift_timer_start(uint32_t milliseconds,
                                   void (*callback)(void* user_data),
                                   void* user_data,
                                   void (*release_user_data)(void* user_data)) {
  if (!callback) {
    if (release_user_data) release_user_data(user_data);
    return 0;
  }
  GlibTimerBox* box = g_new0(GlibTimerBox, 1);
  box->callback = callback;
  box->user_data = user_data;
  box->release_user_data = release_user_data;
  const guint interval = milliseconds > 0 ? (guint)milliseconds : 1u;
  guint id = g_timeout_add_full(G_PRIORITY_DEFAULT, interval, OnGlibTimerTick, box, FreeGlibTimerBox);
  return (uintptr_t)id;
}

void native_swift_timer_stop(uintptr_t timer_id) {
  if (timer_id == 0) return;
  g_source_remove((guint)timer_id);
}

// A GTK tick id belongs to one widget, not to the GLib source namespace.
// Keep its cancellation handle separate from GTK's callback data so the
// widget can disappear first without leaving a dangling Swift handle.
typedef struct {
  GWeakRef widget;
  pthread_t owner;
  guint id;
} GtkFrameHandle;

static gboolean OnGtkFrame(GtkWidget* widget, GdkFrameClock* clock, gpointer data) {
  (void)widget;
  (void)clock;
  return OnGlibTimerTick(data);
}

uintptr_t native_swift_frame_start(void* widget,
                                   void (*callback)(void*),
                                   void* user_data,
                                   void (*release_user_data)(void*)) {
  if (!GTK_IS_WIDGET(widget) || !callback) {
    if (release_user_data) release_user_data(user_data);
    return 0;
  }
  GlibTimerBox* box = g_new0(GlibTimerBox, 1);
  box->callback = callback;
  box->user_data = user_data;
  box->release_user_data = release_user_data;
  guint id = gtk_widget_add_tick_callback(widget, OnGtkFrame, box, FreeGlibTimerBox);
  if (!id) {
    FreeGlibTimerBox(box);
    return 0;
  }
  GtkFrameHandle* handle = g_new0(GtkFrameHandle, 1);
  g_weak_ref_init(&handle->widget, widget);
  handle->owner = pthread_self();
  handle->id = id;
  return (uintptr_t)handle;
}

static gboolean StopGtkFrame(gpointer data) {
  GtkFrameHandle* handle = data;
  GtkWidget* widget = g_weak_ref_get(&handle->widget);
  if (widget) {
    gtk_widget_remove_tick_callback(widget, handle->id);
    g_object_unref(widget);
  }
  g_weak_ref_clear(&handle->widget);
  g_free(handle);
  return G_SOURCE_REMOVE;
}

void native_swift_frame_stop(uintptr_t identifier) {
  GtkFrameHandle* handle = (GtkFrameHandle*)identifier;
  if (!handle) return;
  if (pthread_equal(handle->owner, pthread_self())) {
    StopGtkFrame(handle);
  } else {
    // A Swift object's last reference may be released off the UI thread.
    g_idle_add_full(G_PRIORITY_HIGH, StopGtkFrame, handle, NULL);
  }
}

#elif defined(__ANDROID__)

#include <android/looper.h>
#include <dlfcn.h>
#include <errno.h>
#include <pthread.h>
#include <sys/timerfd.h>
#include <unistd.h>

typedef int (*AndroidDispatchMainPortFn)(void);
typedef void (*AndroidDispatchMainDrainFn)(void*);

static pthread_mutex_t g_android_main_queue_mutex = PTHREAD_MUTEX_INITIALIZER;
static int g_android_main_queue_installed = 0;
static ALooper* g_android_main_looper = NULL;
static AndroidDispatchMainDrainFn g_android_drain_main_queue = NULL;

static void* LookupAndroidDispatchSymbol(const char* name) {
  void* sym = dlsym(RTLD_DEFAULT, name);
  if (sym) return sym;
  void* handle = dlopen("libdispatch.so", RTLD_LAZY | RTLD_NOLOAD);
  if (!handle) {
    handle = dlopen("libdispatch.so", RTLD_LAZY);
  }
  if (!handle) return NULL;
  return dlsym(handle, name);
}

static int OnAndroidMainQueueReady(int fd, int events, void* data) {
  (void)data;
  if ((events & ALOOPER_EVENT_INPUT) != 0) {
    uint64_t wakeup = 0;
    ssize_t count = 0;
    do {
      count = read(fd, &wakeup, sizeof(wakeup));
    } while (count < 0 && errno == EINTR);
    AndroidDispatchMainDrainFn drain = g_android_drain_main_queue;
    if (drain) {
      drain(NULL);
    }
  }
  return 1;
}

void native_swift_install_main_queue(void) {
  AndroidDispatchMainDrainFn drain_now = NULL;
  pthread_mutex_lock(&g_android_main_queue_mutex);
  if (g_android_main_queue_installed) {
    if (g_android_main_looper && ALooper_forThread() == g_android_main_looper) {
      drain_now = g_android_drain_main_queue;
    }
    pthread_mutex_unlock(&g_android_main_queue_mutex);
    if (drain_now) {
      drain_now(NULL);
    }
    return;
  }

  ALooper* looper = ALooper_forThread();
  if (!looper) {
    pthread_mutex_unlock(&g_android_main_queue_mutex);
    return;
  }

  AndroidDispatchMainPortFn get_port =
      (AndroidDispatchMainPortFn)LookupAndroidDispatchSymbol("_dispatch_get_main_queue_port_4CF");
  AndroidDispatchMainDrainFn drain =
      (AndroidDispatchMainDrainFn)LookupAndroidDispatchSymbol("_dispatch_main_queue_callback_4CF");
  if (!get_port || !drain) {
    pthread_mutex_unlock(&g_android_main_queue_mutex);
    return;
  }

  int fd = get_port();
  if (fd < 0) {
    pthread_mutex_unlock(&g_android_main_queue_mutex);
    return;
  }

  g_android_drain_main_queue = drain;
  if (ALooper_addFd(looper, fd, ALOOPER_POLL_CALLBACK, ALOOPER_EVENT_INPUT,
                    OnAndroidMainQueueReady, NULL) != 1) {
    g_android_drain_main_queue = NULL;
    pthread_mutex_unlock(&g_android_main_queue_mutex);
    return;
  }

  ALooper_acquire(looper);
  g_android_main_looper = looper;
  g_android_main_queue_installed = 1;
  drain_now = drain;
  pthread_mutex_unlock(&g_android_main_queue_mutex);

  if (drain_now) {
    drain_now(NULL);
  }
}

typedef struct AndroidTimerEntry {
  uintptr_t id;
  ALooper* looper;
  int fd;
  void (*callback)(void*);
  void* user_data;
  void (*release_user_data)(void*);
  int in_callback;
  int stopped;
  struct AndroidTimerEntry* next;
} AndroidTimerEntry;

static pthread_mutex_t g_android_timer_mutex = PTHREAD_MUTEX_INITIALIZER;
static uintptr_t g_android_next_timer_id = 0;
static AndroidTimerEntry* g_android_timers = NULL;

static AndroidTimerEntry* FindAndroidTimerLocked(uintptr_t id) {
  for (AndroidTimerEntry* entry = g_android_timers; entry != NULL; entry = entry->next) {
    if (entry->id == id) {
      return entry;
    }
  }
  return NULL;
}

static void UnlinkAndroidTimerLocked(AndroidTimerEntry* target) {
  AndroidTimerEntry** prev = &g_android_timers;
  while (*prev) {
    if (*prev == target) {
      *prev = target->next;
      target->next = NULL;
      return;
    }
    prev = &(*prev)->next;
  }
}

static void DestroyAndroidTimerUnlocked(AndroidTimerEntry* entry, int remove_from_looper) {
  if (!entry) return;
  if (remove_from_looper && entry->looper && entry->fd >= 0) {
    ALooper_removeFd(entry->looper, entry->fd);
  }
  if (entry->fd >= 0) {
    close(entry->fd);
    entry->fd = -1;
  }
  if (entry->looper) {
    ALooper_release(entry->looper);
    entry->looper = NULL;
  }
  if (entry->release_user_data) {
    entry->release_user_data(entry->user_data);
  }
  free(entry);
}

static int OnAndroidTimerTick(int fd, int events, void* data) {
  const uintptr_t id = (uintptr_t)data;
  pthread_mutex_lock(&g_android_timer_mutex);
  AndroidTimerEntry* entry = FindAndroidTimerLocked(id);
  if (!entry || entry->stopped) {
    pthread_mutex_unlock(&g_android_timer_mutex);
    return 0;
  }

  if ((events & ALOOPER_EVENT_INPUT) == 0) {
    if ((events & (ALOOPER_EVENT_ERROR | ALOOPER_EVENT_HANGUP)) != 0) {
      entry->stopped = 1;
      UnlinkAndroidTimerLocked(entry);
      pthread_mutex_unlock(&g_android_timer_mutex);
      DestroyAndroidTimerUnlocked(entry, 1);
      return 0;
    }
    pthread_mutex_unlock(&g_android_timer_mutex);
    return 1;
  }

  uint64_t expirations = 0;
  ssize_t count = 0;
  do {
    count = read(fd, &expirations, sizeof(expirations));
  } while (count < 0 && errno == EINTR);
  if (count < 0) {
    pthread_mutex_unlock(&g_android_timer_mutex);
    return 1;
  }

  void (*callback)(void*) = entry->callback;
  void* user_data = entry->user_data;
  entry->in_callback = 1;
  pthread_mutex_unlock(&g_android_timer_mutex);

  if (callback) {
    callback(user_data);
  }

  pthread_mutex_lock(&g_android_timer_mutex);
  entry->in_callback = 0;
  if (entry->stopped) {
    UnlinkAndroidTimerLocked(entry);
    pthread_mutex_unlock(&g_android_timer_mutex);
    DestroyAndroidTimerUnlocked(entry, 1);
    return 0;
  }
  pthread_mutex_unlock(&g_android_timer_mutex);
  return 1;
}

uintptr_t native_swift_timer_start(uint32_t milliseconds,
                                   void (*callback)(void* user_data),
                                   void* user_data,
                                   void (*release_user_data)(void* user_data)) {
  if (!callback) {
    if (release_user_data) release_user_data(user_data);
    return 0;
  }

  ALooper* looper = ALooper_forThread();
  if (!looper) {
    if (release_user_data) release_user_data(user_data);
    return 0;
  }

  int fd = timerfd_create(CLOCK_MONOTONIC, TFD_NONBLOCK | TFD_CLOEXEC);
  if (fd < 0) {
    if (release_user_data) release_user_data(user_data);
    return 0;
  }

  const uint32_t effective_ms = milliseconds > 0 ? milliseconds : 1u;
  struct itimerspec spec;
  spec.it_interval.tv_sec = (time_t)(effective_ms / 1000u);
  spec.it_interval.tv_nsec = (long)((effective_ms % 1000u) * 1000000u);
  spec.it_value = spec.it_interval;
  if (timerfd_settime(fd, 0, &spec, NULL) != 0) {
    close(fd);
    if (release_user_data) release_user_data(user_data);
    return 0;
  }

  AndroidTimerEntry* entry = (AndroidTimerEntry*)calloc(1, sizeof(AndroidTimerEntry));
  if (!entry) {
    close(fd);
    if (release_user_data) release_user_data(user_data);
    return 0;
  }

  ALooper_acquire(looper);
  entry->looper = looper;
  entry->fd = fd;
  entry->callback = callback;
  entry->user_data = user_data;
  entry->release_user_data = release_user_data;

  pthread_mutex_lock(&g_android_timer_mutex);
  uintptr_t id = ++g_android_next_timer_id;
  if (id == 0) {
    id = ++g_android_next_timer_id;
  }
  entry->id = id;
  entry->next = g_android_timers;
  g_android_timers = entry;
  pthread_mutex_unlock(&g_android_timer_mutex);

  if (ALooper_addFd(looper, fd, ALOOPER_POLL_CALLBACK, ALOOPER_EVENT_INPUT,
                    OnAndroidTimerTick, (void*)id) != 1) {
    pthread_mutex_lock(&g_android_timer_mutex);
    UnlinkAndroidTimerLocked(entry);
    pthread_mutex_unlock(&g_android_timer_mutex);
    DestroyAndroidTimerUnlocked(entry, 0);
    return 0;
  }

  return id;
}

void native_swift_timer_stop(uintptr_t timer_id) {
  if (timer_id == 0) return;

  pthread_mutex_lock(&g_android_timer_mutex);
  AndroidTimerEntry* entry = FindAndroidTimerLocked(timer_id);
  if (!entry || entry->stopped) {
    pthread_mutex_unlock(&g_android_timer_mutex);
    return;
  }

  entry->stopped = 1;
  if (entry->fd >= 0) {
    struct itimerspec disarm;
    disarm.it_interval.tv_sec = 0;
    disarm.it_interval.tv_nsec = 0;
    disarm.it_value.tv_sec = 0;
    disarm.it_value.tv_nsec = 0;
    (void)timerfd_settime(entry->fd, 0, &disarm, NULL);
  }

  if (entry->in_callback) {
    pthread_mutex_unlock(&g_android_timer_mutex);
    return;
  }

  UnlinkAndroidTimerLocked(entry);
  pthread_mutex_unlock(&g_android_timer_mutex);
  DestroyAndroidTimerUnlocked(entry, 1);
}

#else

void native_swift_install_main_queue(void) {}

uintptr_t native_swift_timer_start(uint32_t milliseconds,
                                   void (*callback)(void* user_data),
                                   void* user_data,
                                   void (*release_user_data)(void* user_data)) {
  (void)milliseconds;
  (void)callback;
  if (release_user_data) {
    release_user_data(user_data);
  }
  return 0;
}

void native_swift_timer_stop(uintptr_t timer_id) {
  (void)timer_id;
}

#endif
