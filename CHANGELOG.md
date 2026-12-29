# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Changed

- **Default images no longer contain `rsync` and `openssh-client`.** They were shipped by mistake
  (see Fixed). Jobs that relied on them should use `8.4-deploy`.
- `latest` now stays on PHP 8.5; the weekly rebuild previously moved it back to 8.4.
- The `php.version` image label now holds the full PHP version (e.g. `8.4.29`, was `8.4`).
- `install-php-extensions` is copied from a version- and digest-pinned image instead of being
  downloaded from `latest`; PECL `redis` is pinned to 6.3.0 again.
- Images are scanned with Trivy before they are pushed, not after.
- Raised the soft image size limit in CI from 550 MB to 700 MB.
- The manual publish workflow no longer has a default version, which could overwrite an existing
  immutable tag.

### Added

- Cosign signatures and SBOM attestations for the images pushed by the weekly rebuild.
- Automatic sync of `DOCKERHUB.md` to the Docker Hub description.
- TYPO3 and Laravel example projects.

### Fixed

- Default tags were built from the `deploy` stage because it was the last one in the `Dockerfile`.
- Git "dubious ownership" errors when `HOME` is overridden (GitHub container jobs) or the image
  runs as a non-root user: `safe.directory` is now set system-wide.
- `--build-arg RUN_USER=www-data` failed because the user already exists in the base image.
- `docker-php-ext-install` failed in downstream images because the PHP source archive was deleted.

## [1.6.0] - 2026-10-28

### Added
- Official support for **PHP 8.5**.

### Changed
- Rewrote the extension installation process to use `mlocati/docker-php-extension-installer`. This resolves critical build failures for PHP 8.5 (OPcache and Redis) and removes the need for manual system library (`lib*-dev`) management.
- Simplified `Dockerfile` by removing fragile manual dependency purging logic.

### Fixed
- Fixed `redis` and `opcache` compilation errors on PHP 8.5.


## [1.5.0] - 2026-06-27

### Added

- Opt-in **`8.4-deploy`** image variant (`Dockerfile` `deploy` target) with `rsync` and
  `openssh-client` for TYPO3/PHP deploy pipelines; published on release and weekly rebuild.
- `scripts/verify-deploy-image.sh` — fail-fast validation for the deploy variant.
- Contributor Covenant Code of Conduct.
- Architecture, CI workflow, and project context documentation.

### Changed

- Bumped Composer from 2.8 to 2.10.
- Refreshed GitHub Actions dependency group.
- Added optional deploy image variant documentation across README, Docker Hub description,
  examples, and contributing docs.

## [1.4.0] - 2026-06-10

### Added

- Trivy image vulnerability scan in CI (CRITICAL/HIGH, ignore-unfixed) via reusable composite
  action `.github/actions/trivy-image-scan`, with `.trivyignore` suppressing non-exploitable
  `linux-libc-dev` kernel-header CVEs.
- CodeQL code scanning (GitHub default setup) for the Actions workflows.
- GD functional smoke test (truecolor + PNG/WebP/JPEG) and MySQL/MariaDB PDO smoke test in CI
  and local runner.
- Hadolint Dockerfile lint job (`.hadolint.yaml`).
- Image-size reporting per PHP version in CI (warns past a soft limit).
- `linux/arm64` to published + weekly-rebuild manifests (multi-arch via QEMU).
- Build provenance and SBOM on publish.
- Cosign keyless signing of published image digests; verification documented in `SECURITY.md`.
- `EXTRA_EXTENSIONS` and `RUN_USER` build args for opt-in extra extensions and non-root images.
- Informational `HEALTHCHECK` (php -v) on the final image.
- Optional TYPO3 Testing Framework integration check (SQLite) in CI.
- `SECURITY.md`, `CONTRIBUTING.md`, label taxonomy (`.github/labels.yml`) with auto-sync
  workflow, and a README "Using this image from another org / CI" section.

### Changed

- Pinned Composer to `composer:2.8` (was rolling `composer:2`) for reproducible builds.
- Docs/examples now use `<php>-v<LATEST>` placeholders linking to Releases instead of hard
  immutable tags, to prevent drift.

### Fixed

- weekly-rebuild workflow now publishes rolling tags (incl. `latest` for the highest PHP)
  via `docker/metadata-action`; previously invalid `type=raw,...` strings were passed as
  literal tags.

## [1.3.0] - 2026-06-06

### Added

- `scripts/verify-image.sh` for shared runtime validation across Dockerfile, CI, and local testing.
- PostgreSQL and Redis runtime smoke tests in GitHub CI.
- weekly rebuild workflow for rolling tags.
- Dependabot configuration for GitHub Actions and Docker updates.

### Fixed

- corrected branch references and CI badge links for `master`.
- added top-level `test-local.sh` wrapper to mirror docs and simplify local execution.

## [1.2.0] - 2026-05-29

### Added

- See GitHub release notes for details.

## [1.1.0] - 2026-05-25

### Added

- Enhance PHP CI image with additional database and image extensions.

## [1.0.0] - 2026-05-22

### Added

- Initial release and baseline features (Composer, PostgreSQL, SQLite, Redis, GD).
