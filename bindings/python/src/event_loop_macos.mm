#include "event_loop.h"

#include "capi/event_loop_shim.h"

void nativeapi_py_start_event_loop(uint64_t window) {
  nativeapi::capi::StartPlatformEventLoop(window);
}

int nativeapi_py_pump_event_loop(void) {
  return nativeapi::capi::PumpPlatformEventLoop();
}
