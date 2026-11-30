#!/usr/bin/env bash
set -euo pipefail

origin=${1:-http://127.0.0.1:3080}
host=${2:-guistoff081.dev}

curl --fail --silent --show-error --retry 15 --retry-all-errors --retry-delay 1 "$origin/up" >/dev/null

for path in / /about /contact /resume /cases /cases/guardcenter /posts /posts/characterization-tests-before-refactoring /sitemap.xml /robots.txt; do
  curl --fail --silent --show-error --header "Host: $host" "$origin$path" >/dev/null
  echo "PASS $path"
done

test "$(curl --silent --output /dev/null --write-out '%{http_code}' --header 'Host: invalid.example' "$origin/")" = 403
echo "PASS host validation"
test "$(curl --silent --output /dev/null --write-out '%{http_code}' --header "Host: $host" "$origin/cases/missing")" = 404
echo "PASS unknown case"
test "$(curl --silent --output /dev/null --write-out '%{http_code}' --header "Host: $host" "$origin/admin")" = 302
echo "PASS private admin"
