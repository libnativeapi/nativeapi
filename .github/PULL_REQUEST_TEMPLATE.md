<!--
IMPORTANT — PR Policy for libnativeapi/nativeapi:
- For C++ API or platform implementation changes, open a PR ONLY in https://github.com/libnativeapi/nativeapi-core.
- Do NOT open a PR here if it only bumps the `core` submodule pointer or refreshes `AUTO-GENERATED` files under `bindings/` or `website/content/api/`. Maintainers handle codegen sync after merging `core`.
- Open a PR in this repo ONLY when changing hand-written (non-generated) code in `bindings/`, generator logic in `tools/codegen/`, `specs/`, `examples/`, or `website/`.
-->

## Summary

<!-- Describe what hand-written (non-generated) workspace or binding changes this PR makes. -->

## Related Core PR / Issue

- Closes #

## Checklist

- [ ] This PR modifies hand-written (non-generated) code (not just a `core` pointer bump or pure codegen sync).
- [ ] Generated files (if any) were updated via `./codegen` and pass `./codegen check`.
- [ ] Relevant tests / linters pass locally.
