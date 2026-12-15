# Contributing to FamixTagging

## Branches

FamixTagging has only one long-lived branch, `master`. It holds the code that we release, and it is the branch that pull requests target.

Every change is made on a feature branch created from `master`, named after the change, for example `fix-tag-parent-removal`. The feature branch is merged back into `master` through a pull request. We do not use a `development` branch anymore, so a pull request must not target it.

## Releases

We work on `master` and we release often. A change merged into `master` can be released as soon as it is ready, so keep each pull request small and self-contained.

Each release is a Git tag of the form `vX.Y.Z`, and the version follows semantic versioning:

- **X** is the major version. It changes for breaking changes.
- **Y** is the minor version. It changes for new features that stay backward compatible.
- **Z** is the patch version. It changes for bug fixes only.

Projects that depend on FamixTagging should depend on a floating tag such as `v1.x.x` rather than on `master`, so they receive compatible releases without changing their baseline.

## Dependencies

FamixTagging depends on Famix and on MaterialColors through the Metacello baseline in `src/BaselineOfFamixTagging/BaselineOfFamixTagging.class.st`. The baseline loads MaterialColors from its floating tag `v2.x.x`. It still loads Famix from the `development` branch, which should be replaced by a floating tag once Famix publishes one.
