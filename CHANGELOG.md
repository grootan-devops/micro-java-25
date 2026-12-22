# Changelog

All notable changes to this project are documented here.

The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project follows [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.4.2] - 2026-12-22

### Changed

- Updated [`grootan-devops/micro-root`](https://github.com/grootan-devops/micro-root) from [`1.2.3` to `1.2.4`](https://github.com/grootan-devops/micro-root/releases/tag/1.2.4)

## [1.4.1] - 2026-12-15

### Changed

- Updated [`grootan-devops/micro-root`](https://github.com/grootan-devops/micro-root) from [`1.2.2` to `1.2.3`](https://github.com/grootan-devops/micro-root/releases/tag/1.2.3)

## [1.4.0] - 2026-12-03

### Changed

- Updated [`adoptium/temurin25-binaries`](https://github.com/adoptium/temurin25-binaries) from [`25.0.3+9` to `25.0.5+8`](https://github.com/adoptium/temurin25-binaries/releases/tag/25.0.5+8)
- Updated [`grootan-devops/micro-root`](https://github.com/grootan-devops/micro-root) from [`1.0.0` to `1.2.2`](https://github.com/grootan-devops/micro-root/releases/tag/1.2.2)

## [1.3.3] - 2026-12-03

### Fixed

- `ci_image_test.sh` reads the expected Java version from `buildah.sh` instead of a
  hard-coded value, so a version bump (such as a Renovate update) is smoke-tested as built
  rather than failing on the old version.

## [1.3.2] - 2026-12-03

### Fixed

- Pinned the Temurin JDK Renovate annotation to the `25` series this image is named after, so
  Renovate only proposes 25 updates instead of the newest upstream release (such as 26).

## [1.3.1] - 2026-10-22

### Changed

- Switched the `micro-root` base image Renovate annotation from `gitlab-tags` to `github-tags`
  (`grootan-devops/micro-root`), so Renovate can track new base image releases again.

## [1.3.0] - 2026-10-22

### Changed

- Updated CI library to `1.6.0`
- Moved image test to ci library

## [1.2.0] - 2026-09-30

### Added

- `libstdc++` so JNI libraries built against the C++ runtime (for example RocksDB, used by
  ThingsBoard) load in the image.

## [1.1.1] - 2026-09-23

### Changed

- Use the fully qualified `docker.io/grootantech/micro-root` reference so Buildah does not require interactive short-name resolution.

## [1.1.0] - 2026-09-22

### Changed

- Pinned the GitHub Actions build, verification, and release workflows to `github-ci-library` 1.0.0.

## [1.0.0] - 2026-09-22

### Added

- Initial Eclipse Temurin Java 25 Buildah image based on micro-root 1.5.1.
- GitHub Actions build, smoke-test, security-scan, and release workflows.
