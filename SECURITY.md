# Security Policy

`php-ci` is a base Docker image consumed by many TYPO3 / Laravel / PHP pipelines, so
vulnerabilities here can have downstream blast radius. Reports are taken seriously.

## Supported versions

| Tag pattern | Example | Support |
|---|---|---|
| Rolling PHP minor | `8.5`, `8.4`, `8.3`, `8.2`, `8.1` | Rebuilt weekly with upstream Debian + PHP security patches (see note on end-of-life PHP) |
| `latest` | `latest` | Alias of the highest supported PHP rolling tag (`8.5`) |
| Immutable release | `<php>-v<x.y.z>` (e.g. `8.4-v1.6.0`) | Frozen at publish time; superseded by newer releases, not patched in place |

**End-of-life PHP:** 8.1 has had no upstream PHP security fixes since 2025-12-31, and support for
8.2 ends on 2026-12-31. After those dates their tags only receive Debian package updates.

Only the **current** rolling tags receive fixes. Pin an immutable tag for reproducibility,
but track the [Releases](https://github.com/himanshuramavat/php-ci/releases) page and rebase
onto a newer immutable tag to pick up security updates.

## Reporting a vulnerability

- **Preferred:** open a private advisory via **GitHub Security Advisories**
  (repo → *Security* → *Report a vulnerability*).
- **Email:** the maintainer (see [README](./README.md#maintainer)).

Please do **not** open public issues for undisclosed vulnerabilities.

### What to include

- Affected tag(s) / PHP version(s) and image digest.
- Affected package or extension and CVE id if known.
- Reproduction steps or proof of concept.

### Response targets

| Stage | Target |
|---|---|
| Acknowledgement | 3 business days |
| Initial assessment | 7 business days |
| Fix or mitigation for rolling tags | best effort, prioritised by severity |

## Image scanning

CI runs [Trivy](https://trivy.dev/) on every image (amd64) before it is pushed and fails on **CRITICAL/HIGH**
fixable OS/library CVEs (`ignore-unfixed: true`). Non-exploitable kernel-header findings
(`linux-libc-dev`) are suppressed in [`.trivyignore`](./.trivyignore) — the kernel does not
run inside the container.

## Verifying image signatures

Published immutable tags, and rolling tags from the weekly rebuild, are signed with [cosign](https://docs.sigstore.dev/) (keyless,
GitHub OIDC). Verify before deploying:

```bash
cosign verify \
  --certificate-identity-regexp 'https://github.com/himanshuramavat/php-ci/.+' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  ghcr.io/himanshuramavat/php-ci:8.4-v1.6.0
```
