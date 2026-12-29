---
title: "Choosing a PHP CI Docker image in 2026: TYPO3, Laravel, GitHub Actions & GitLab CI"
description: "Stop wasting time with apt-get install and docker-php-ext-install in your CI pipelines. Here is how to choose the right PHP CI image for your project."
tags: ["php", "docker", "ci", "devops", "typo3", "laravel"]
---

# Choosing a PHP CI Docker image in 2026: TYPO3, Laravel, GitHub Actions & GitLab CI

If you've ever spent an afternoon debugging why `gd` or `intl` isn't installed in your GitHub Action, or why your GitLab CI pipeline takes 5 minutes just to install PHP extensions, you know the "Boilerplate Pain."

The typical pattern looks like this:
```yaml
- name: Install PHP extensions
  run: |
    apt-get update
    apt-get install -y libpng-dev ...
    docker-php-ext-install gd pdo_mysql ...
```

It's slow, fragile, and repetitive. In 2026, you should be using a pre-baked CI image. But not all images are created equal.

## What to look for in a PHP CI Image

When evaluating an image for your enterprise or open-source project, look for these five pillars of quality:

### 1. Version Freshness & Range
Your image should support the latest stable PHP releases (currently 8.5) and maintain a reasonable range of legacy support (down to 8.1). If an image is still stuck on PHP 8.2 as its "latest," it's a red flag.

### 2. Built-in Extension Breadth
The "big ones" (intl, gd, bcmath, zip, opcache) should be there by default. For TYPO3 or Laravel, you specifically need `pdo_mysql`, `pdo_pgsql`, and `pdo_sqlite` for various testing strategies.

### 3. Security & Trust
In a world of supply chain attacks, "just pulling from a random user" isn't enough. Look for:
- **Multi-arch support**: Works on `amd64` and `arm64` (essential for modern runners).
- **Vulnerability Scanning**: Regular Trivy or Snyk scans.
- **Image Signing**: Support for `cosign` to verify that the image you pull is the one the author pushed.

### 4. CI Provider Native Integration
The image should work seamlessly across GitHub Actions, GitLab CI, and Bitbucket Pipelines without requiring complex `entrypoint` overrides.

### 5. Immutable Pinning
Rolling tags (like `:8.4`) are great for dev, but production pipelines need immutable tags (like `:8.4-v1.5.0`) or digest pinning (`sha256:...`) to prevent "it worked yesterday" failures.

## How the Alternatives Compare

| Feature | php-ci | Official PHP | mlocati installer | Specialized (TYPO3/etc) |
| :--- | :---: | :---: | :---: | :---: |
| **Setup Time** | Instant | High (manual) | Medium | Instant |
| **Build Speed** | Fastest | Slowest | Medium | Fast |
| **Extensions** | Pre-baked | Minimal | Custom | Specialized |
| **Signed** | ✅ Yes | ❌ No | N/A | Often No |
| **Multi-arch** | ✅ Yes | ✅ Yes | ✅ Yes | Mixed |
| **General Purpose**| ✅ Yes | ✅ Yes | ✅ Yes | ❌ No |

### When to use what:
- **Use `php-ci`** if you want a "it just works" experience for TYPO3, Laravel, or general PHP projects with high security standards (signing) and fast pipeline starts.
- **Use official `php` images** if you have a highly unconventional set of extensions that require complex system-level configuration.
- **Use `mlocati/php-extension-installer`** if you prefer to build your own custom image and want a reliable tool to manage the installation process.
- **Use specialized images** (like those from the TYPO3 core team) if you need deep, internal framework-specific optimizations that go beyond standard CI needs.

## Putting it into Practice: Working Pipelines

### TYPO3 Extension Example (GitHub Actions)
```yaml
jobs:
  test:
    runs-on: ubuntu-latest
    container:
      image: ghcr.io/himanshuramavat/php-ci:8.4
    steps:
      - uses: actions/checkout@v4
      - run: composer install
      - run: vendor/bin/phpunit
```

### Laravel Project Example (GitLab CI)
```yaml
test_job:
  image: ghcr.io/himanshuramavat/php-ci:8.4
  script:
    - composer install
    - php artisan test
```

## Final Thoughts

Your CI pipeline is the heartbeat of your project. Every second saved in the "setup" phase is a second gained in the "feedback" phase. By moving to a signed, pre-baked image like `php-ci`, you reduce your attack surface and your frustration.

*Disclosure: I am the author of `php-ci`. I built it because I was tired of writing the same `apt-get` commands for every TYPO3 project I touched. My goal is to provide a community resource that follows modern DevOps best practices.*
