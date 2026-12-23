#include "event_loop.h"

#include "capi/event_loop_shim.h"

namespace nativeapi_js {

void StartEventLoop(uint64_t window) {
  nativeapi::capi::StartPlatformEventLoop(window);
}

int PumpEventLoop() {
  return nativeapi::capi::PumpPlatformEventLoop();
}

}  // namespace nativeapi_js
