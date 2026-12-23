#include <memory>

#include "../runtime.h"
#include "../../../core/src/foundation/dispatcher.h"

namespace {

struct DispatchData {
  void* data = nullptr;
  void (*release)(void*) = nullptr;
  bool armed = false;

  ~DispatchData() {
    if (armed && release != nullptr && data != nullptr) {
      release(data);
    }
  }
};

}  // namespace

void nativeapi_go_init() {
  nativeapi::SetMainThread();
}

bool nativeapi_go_poll_events(int timeout_ms) {
  return nativeapi::RunMainThreadLoopFor(timeout_ms);
}

bool nativeapi_go_dispatch(void (*callback)(void*), void* data, void (*release)(void*)) {
  std::shared_ptr<DispatchData> guard;
  try {
    guard = std::make_shared<DispatchData>();
    guard->data = data;
    guard->release = release;
    guard->armed = true;
    bool posted = nativeapi::RunOnMainThread([callback, guard] {
      if (callback != nullptr) {
        callback(guard->data);
      }
      // `guard`'s destructor releases `data` once the callback finishes or if
      // the queued work is dropped without running during shutdown.
    });
    if (!posted) {
      // Caller releases `data` immediately when Dispatch returns false.
      guard->armed = false;
      return false;
    }
    return true;
  } catch (...) {
    if (guard) {
      guard->armed = false;
    }
    return false;
  }
}
