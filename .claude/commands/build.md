Drive build and verification through `just`.

1. Run `just check`.
2. If the repo exposes more specific build flows, prefer the relevant namespaced recipe such as `just build-frontend`.
3. Fix root-cause failures, then rerun the narrow command and the full check.
4. Report what passed, what changed, and any residual gaps.
