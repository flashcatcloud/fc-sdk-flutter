# Agent guide

Notes for anyone (human or coding agent) changing or releasing this repository.

## Branches

`publish` is the release branch. Pull requests target `publish`, and releases are tagged on it.

## Release notes

Every release publishes this version's section of its package's `CHANGELOG.md` as the GitHub Release body. The release workflow cuts that section out with `.github/scripts/extract-release-notes.sh` **before anything is published**, and the run fails when the section is missing, empty, or present more than once. There is no fallback text, so a release without notes does not go out.

- Write the section before you tag the release.
- Write user-facing changes only: what someone using the SDK will notice (new features, fixes, behaviour changes, required migrations). Leave out CI, refactoring and test-only changes.
- Use exactly the heading format below. The version in the heading must equal the version being released.
- `.github/scripts/extract-release-notes.sh` is shared by all Flashcat SDK repositories. Keep it byte-identical to the other copies; change it everywhere or not at all.

Each package has its own version line and its own `CHANGELOG.md`. The tag decides which one is used:

| Tag | Changelog |
|---|---|
| `flashcat_flutter_plugin-vX.Y.Z` | `packages/datadog_flutter_plugin/CHANGELOG.md` |
| `flashcat_webview_tracking-vX.Y.Z` | `packages/datadog_webview_tracking/CHANGELOG.md` |
| `flashcat_tracking_http_client-vX.Y.Z` | `packages/datadog_tracking_http_client/CHANGELOG.md` |

Heading: `## X.Y.Z`, added at the top of that package's file.

Some package changelogs still carry upstream version headings further down. A version that already appears as a heading in the file counts as a duplicate and fails the release.

## Releasing

Tag the release on `publish` with the package tag and push it; `.github/workflows/publish-pub-dev.yml` checks that it matches the package's `pubspec.yaml` version, publishes to pub.dev, then creates the GitHub Release. Releases of a single package are never marked as the repository's latest release; versions with a `-` suffix are marked as prereleases.
