# Announcements

## TYPO3 Slack (#typo3-cms)
Hi everyone! 👋 

I've been working on a project called `php-ci` to solve the "CI boilerplate pain" when setting up pipelines for TYPO3 extensions and Laravel projects.

It's a set of pre-baked, signed, and multi-arch Docker images (PHP 8.1–8.5) that include all the common extensions (gd, intl, pdo_sqlite for functional tests, etc.) and Composer 2. No more `apt-get install` or `docker-php-ext-install` in your YAML files!

🚀 Check it out: https://github.com/himanshuramavat/php-ci
📖 Docs: https://himanshuramavat.github.io/php-ci-docs/

I'd love to get some feedback from the community on the extension list or the documentation. Thanks!

---

## TYPO3 Forum
**Title:** New Open Source Project: php-ci — Pre-baked Docker images for TYPO3 CI pipelines

**Body:**
Hello TYPO3 Community,

Setting up CI pipelines for TYPO3 extensions often involves a lot of repetitive configuration to get the right PHP extensions and system libraries installed. To simplify this, I've created `php-ci`.

`php-ci` provides a collection of reusable Docker images (available on GHCR and Docker Hub) that support PHP 8.1 through 8.5. They are designed specifically for CI environments (GitHub Actions, GitLab CI, Bitbucket Pipelines) and include everything needed for TYPO3 unit and functional tests out of the box.

**Key Features:**
- **Pre-installed Extensions:** gd, intl, bcmath, pdo_sqlite, etc.
- **Multi-Arch:** Supports both amd64 and arm64.
- **Signed:** Images are signed with cosign for supply chain security.
- **Fast:** No more extension compilation during your CI runs.

I'm looking for feedback on whether this fills a gap in your current workflows and if there are any other extensions that should be included.

**Repository:** https://github.com/himanshuramavat/php-ci
**Documentation:** https://himanshuramavat.github.io/php-ci-docs/

Looking forward to your thoughts!
