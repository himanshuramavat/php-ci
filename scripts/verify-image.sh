#!/usr/bin/env bash
set -euo pipefail

# Verify that the binary PHP version is healthy
echo "Verifying PHP binary..."
BINARY_VERSION=$(php -r 'echo PHP_MAJOR_VERSION.".".PHP_MINOR_VERSION;')
if [[ -z "$BINARY_VERSION" ]]; then
    echo "ERROR: Could not determine binary PHP version" >&2
    exit 1
fi
echo "Binary PHP version: ${BINARY_VERSION}"

REQUIRED_EXTENSIONS=(
  mysqli
  sodium
  pdo_mysql
  pdo_pgsql
  pgsql
  pdo_sqlite
  gd
  redis
  bcmath
  intl
  zip
  mbstring
  fileinfo
  json
  ctype
  tokenizer
  xml
  pdo
)

for ext in "${REQUIRED_EXTENSIONS[@]}"; do
  php -r "exit(extension_loaded('${ext}') ? 0 : 1);" || {
    echo "ERROR: Missing PHP extension: ${ext}" >&2
    exit 1
  }
done

php -m | grep -qi 'opcache'
php -m | grep -qE '^(mysqli|sodium|PDO|pdo_mysql|pdo_pgsql|pgsql|pdo_sqlite|gd|redis|bcmath|intl|zip)$'
composer --version | grep -qi 'Composer version'
git --version >/dev/null
git config --system --get-all safe.directory | grep -qxF '*' || {
  echo "ERROR: git safe.directory '*' is not set system-wide" >&2
  exit 1
}
jq --version >/dev/null
