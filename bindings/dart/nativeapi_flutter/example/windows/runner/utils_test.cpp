#include "utils.h"

#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>

namespace {

int g_failures = 0;

void ExpectEqual(bool actual, bool expected, const char* name) {
  if (actual != expected) {
    std::cerr << "FAIL: " << name << " (expected " << expected << ", got "
              << actual << ")\n";
    ++g_failures;
  }
}

}  // namespace

int main() {
  ExpectEqual(ShouldStartHidden({}), false, "empty_arguments");
  ExpectEqual(ShouldStartHidden({"--verbose", "file.txt"}), false,
              "unrelated_arguments");
  ExpectEqual(ShouldStartHidden({"--start-hidden"}), true, "exact_flag");
  ExpectEqual(ShouldStartHidden({"--profile", "--start-hidden", "--other"}),
              true, "flag_among_other_arguments");
  ExpectEqual(ShouldStartHidden({"--start-hidden=true"}), false,
              "flag_with_value_suffix_not_matched");
  ExpectEqual(ShouldStartHidden({"--start-hidden-extra"}), false,
              "flag_prefix_not_matched");
  ExpectEqual(ShouldStartHidden({"start-hidden"}), false,
              "missing_leading_dashes_not_matched");
  ExpectEqual(ShouldStartHidden({"--START-HIDDEN"}), false,
              "case_sensitive_flag");
  ExpectEqual(ShouldStartHidden({"--", "--start-hidden"}), false,
              "flag_after_end_of_options_ignored");
  ExpectEqual(ShouldStartHidden({"--start-hidden", "--", "--other"}), true,
              "flag_before_end_of_options_matched");

  if (g_failures != 0) {
    return EXIT_FAILURE;
  }
  return EXIT_SUCCESS;
}
