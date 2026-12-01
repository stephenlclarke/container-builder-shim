# test(fssync): cover invalid encoded BuildKit metadata

## Problem and behavior

The fork already includes Apple's fix for URL-encoded metadata. This PR adds coverage for malformed escapes in `include-patterns`, `followpaths` and `dir-name`. The README explains how the shim preserves individual exclusion patterns. The Go implementation, dependencies and whole-context fallback are unchanged.

## Validation

Run the complete Go test suite with coverage, Go vet, Linux production cross-compilation, formatting checks and scoped Markdown lint against the signed merge commit. Retain raw outputs and exact source identity separately. Existing release artifacts and benchmark baselines remain immutable.

## Compatibility and risks

This change does not qualify a new image or update a consumer pin. A newly published image still requires the normal release gates. Related: [issue](ISSUE-upstream-sync-20261019.md) and [Apple PR 103](https://github.com/apple/container-builder-shim/pull/103).
