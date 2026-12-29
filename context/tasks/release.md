# Task: Release php-ci

Immutable tags are published by `.github/workflows/publish-php-ci.yml`.

---

## Pre-release checklist

- [ ] Changes merged to `master`
- [ ] `./test-local.sh` passes (or at least affected PHP versions)
- [ ] `CHANGELOG.md`: move `[Unreleased]` items under new `## [x.y.z] - YYYY-MM-DD`
- [ ] If `DOCKERHUB.md` changed, check that `dockerhub-description.yml` synced it to [Docker Hub](https://hub.docker.com/r/himanshuramavat/php-ci)
- [ ] Docs site updated in https://github.com/himanshuramavat/php-ci-docs if user-facing behaviour changed

---

## Tag and push

```bash
git tag vX.Y.Z
git push origin vX.Y.Z
```

Push to `himanshuramavat/php-ci` remote (this nested repo's `origin`).

---

## What the publish workflow does

1. Resolves version from tag (`v1.5.0` → `1.5.0`)
2. Builds matrix PHP 8.5, 8.4, 8.3, 8.2, 8.1 (unless manual dispatch overrides)
3. Pushes to GHCR + Docker Hub:
   - `<php>` (rolling — also refreshed on weekly rebuild)
   - `<php>-vX.Y.Z` (immutable)
   - `latest` on highest PHP only
4. Builds `8.4-deploy` + `8.4-deploy-vX.Y.Z`
5. Attaches provenance + SBOM
6. Trivy-scans an amd64 build before each push
7. Cosign-signs digests (keyless, GitHub OIDC)
8. Post-build smoke on Docker Hub

---

## Manual publish (workflow_dispatch)

GitHub Actions → *Publish PHP CI Image* → Run workflow:

- `image_version`: e.g. `1.6.1` (no default; reusing a version overwrites its immutable tags)
- `php_versions`: e.g. `8.5,8.4,8.3,8.2,8.1`
- `push_latest`: true/false

Use for hotfix republish without a tag only if project policy allows (prefer tags).

---

## After publish — downstream consumers

Bump `PHP_CI_VERSION` in each consumer's `.gitlab-ci.yml` (see `context/consumer-integration.md` for the list).

---

## Rolling vs immutable

| Tag | Updated by |
|---|---|
| `8.5`, `latest` | Weekly rebuild **and** each release push |
| `8.4-v1.5.0` | **Only** at `v1.5.0` publish — frozen forever |

Consumers on immutable pins must bump version to get security fixes.

---

## Verify published image

```bash
docker pull himanshuramavat/php-ci:8.4-vX.Y.Z
docker run --rm himanshuramavat/php-ci:8.4-vX.Y.Z /usr/local/bin/verify-image.sh
```

Cosign verification: see `SECURITY.md`.
