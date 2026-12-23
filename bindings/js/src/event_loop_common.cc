#include "event_loop.h"

#include "capi/event_loop_shim.h"

namespace nativeapi_js {

bool IsPlatformMainThread() {
  return nativeapi::capi::IsPlatformMainThread();
}

#if !defined(__APPLE__)

void StartEventLoop(uint64_t window) {
  nativeapi::capi::StartPlatformEventLoop(window);
}

int PumpEventLoop() {
  return nativeapi::capi::PumpPlatformEventLoop();
}

#endif

}  // namespace nativeapi_js
