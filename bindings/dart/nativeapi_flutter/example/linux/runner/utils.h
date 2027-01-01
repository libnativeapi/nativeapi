#ifndef RUNNER_UTILS_H_
#define RUNNER_UTILS_H_

#include <cstring>

// Returns true if |arguments| (a null-terminated array of arguments after the
// binary name) includes the opt-in "--start-hidden" flag before any "--"
// end-of-options separator.
inline bool ShouldStartHidden(const char* const* arguments) {
  if (arguments == nullptr) {
    return false;
  }
  for (const char* const* arg = arguments; *arg != nullptr; ++arg) {
    if (std::strcmp(*arg, "--") == 0) {
      break;
    }
    if (std::strcmp(*arg, "--start-hidden") == 0) {
      return true;
    }
  }
  return false;
}

#endif  // RUNNER_UTILS_H_
