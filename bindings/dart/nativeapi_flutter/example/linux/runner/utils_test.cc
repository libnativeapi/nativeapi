#include "utils.h"

#include <cstdlib>
#include <iostream>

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
  const char* empty[] = {nullptr};
  const char* unrelated[] = {"--verbose", "file.txt", nullptr};
  const char* exact[] = {"--start-hidden", nullptr};
  const char* among_others[] = {"--profile", "--start-hidden", "--other",
                                nullptr};
  const char* with_value[] = {"--start-hidden=true", nullptr};
  const char* with_suffix[] = {"--start-hidden-extra", nullptr};
  const char* missing_dashes[] = {"start-hidden", nullptr};
  const char* uppercase[] = {"--START-HIDDEN", nullptr};
  const char* after_separator[] = {"--", "--start-hidden", nullptr};
  const char* before_separator[] = {"--start-hidden", "--", "--other", nullptr};

  ExpectEqual(ShouldStartHidden(nullptr), false, "null_arguments");
  ExpectEqual(ShouldStartHidden(empty), false, "empty_arguments");
  ExpectEqual(ShouldStartHidden(unrelated), false, "unrelated_arguments");
  ExpectEqual(ShouldStartHidden(exact), true, "exact_flag");
  ExpectEqual(ShouldStartHidden(among_others), true,
              "flag_among_other_arguments");
  ExpectEqual(ShouldStartHidden(with_value), false,
              "flag_with_value_suffix_not_matched");
  ExpectEqual(ShouldStartHidden(with_suffix), false, "flag_prefix_not_matched");
  ExpectEqual(ShouldStartHidden(missing_dashes), false,
              "missing_leading_dashes_not_matched");
  ExpectEqual(ShouldStartHidden(uppercase), false, "case_sensitive_flag");
  ExpectEqual(ShouldStartHidden(after_separator), false,
              "flag_after_end_of_options_ignored");
  ExpectEqual(ShouldStartHidden(before_separator), true,
              "flag_before_end_of_options_matched");

  if (g_failures != 0) {
    return EXIT_FAILURE;
  }
  return EXIT_SUCCESS;
}
