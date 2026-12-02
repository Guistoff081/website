#!/usr/bin/env bash
set -euo pipefail

origin=${1:-http://127.0.0.1:3080}
origin=${origin%/}
public=false
case "$origin" in
  https://*) public=true; host=${origin#https://} ;;
  http://127.0.0.1:*|http://localhost:*) host=guistoff081.dev ;;
  *) echo "Use a public HTTPS origin or a loopback HTTP origin." >&2; exit 2 ;;
esac

if [[ ${origin#*://} == */* ]]; then
  echo "Pass an origin without a path." >&2
  exit 2
fi

host=${2:-$host}
canonical_host=${3:-$host}
canonical_origin="https://$canonical_host"
headers=()
if ! $public; then
  headers=(--header "Host: $host")
fi

request() {
  curl --silent --show-error --max-time 10 "${headers[@]}" "$@"
}

expect_status() {
  local path=$1 expected=$2 actual
  actual=$(request --output /dev/null --write-out '%{http_code}' "$origin$path")
  if [[ $actual != "$expected" ]]; then
    echo "$path returned $actual, expected $expected" >&2
    return 1
  fi
}

expect_text() {
  local body=$1 expected=$2 description=$3
  if [[ $body != *"$expected"* ]]; then
    echo "Missing $description" >&2
    return 1
  fi
}

request --fail --retry 15 --retry-all-errors --retry-delay 1 --retry-max-time 20 "$origin/up" >/dev/null

for path in / /pt-br /about /contact /resume /pt-br/resume /projects /pt-br/projects /cases /cases/guardcenter /cases/creditcorpbr /cases/classepay /cases/rw-interactive /cases/bora-impactar /cases/cesar-hp-rd /cases/wtf-omnichannel /cases/saberpay /posts /posts/characterization-tests-before-refactoring; do
  expect_status "$path" 200
  echo "PASS $path"
done

html=$(request --fail "$origin/pt-br")
expect_text "$html" '<html lang="pt-BR"' 'Portuguese document language'
expect_text "$html" "<link rel=\"canonical\" href=\"$canonical_origin/pt-br\">" 'Portuguese canonical URL'
expect_text "$html" "<link rel=\"alternate\" hreflang=\"en\" href=\"$canonical_origin/\">" 'English alternate'
expect_text "$html" "<link rel=\"alternate\" hreflang=\"x-default\" href=\"$canonical_origin/\">" 'default alternate'
expect_text "$html" "<meta property=\"og:image\" content=\"$canonical_origin/brand/social-pt-br.png\">" 'Portuguese share image'
expect_text "$html" '<meta name="twitter:card" content="summary_large_image">' 'large share card'
expect_text "$html" '<link rel="icon" href="/favicon-96.png"' 'branded favicon'
if [[ $html =~ href=\"(/assets/[^\"[:space:]]+\.css)\" ]]; then
  expect_status "${BASH_REMATCH[1]}" 200
else
  echo "Missing fingerprinted stylesheet" >&2
  exit 1
fi
echo "PASS localized metadata and stylesheet"

for asset in /favicon.ico /favicon-96.png /apple-touch-icon.png /brand/social-en.png /brand/social-pt-br.png; do
  expect_status "$asset" 200
done
echo "PASS favicon, Apple icon and both social cards"

case_html=$(request --fail "$origin/cases/cesar-hp-rd")
expect_text "$case_html" "employed by CESAR" "CESAR employment attribution"
echo "PASS CESAR case attribution"

classepay_html=$(request --fail "$origin/cases/classepay")
expect_text "$classepay_html" "contracted through Atlantis" "ClassePay Atlantis attribution"
resume_html=$(request --fail "$origin/resume")
expect_text "$resume_html" "Contracted through Atlantis Software Solutions" "résumé Atlantis badge"
echo "PASS Atlantis engagement attribution"

sitemap=$(request --fail "$origin/sitemap.xml")
expect_text "$sitemap" "<loc>$canonical_origin/pt-br</loc>" 'Portuguese profile in sitemap'
expect_text "$sitemap" "<loc>$canonical_origin/cases/guardcenter</loc>" 'published GuardCenter case in sitemap'
expect_text "$sitemap" "<loc>$canonical_origin/cases/cesar-hp-rd</loc>" 'published CESAR case in sitemap'
robots=$(request --fail "$origin/robots.txt")
if [[ $host == "$canonical_host" ]]; then
  expect_text "$robots" "Sitemap: $canonical_origin/sitemap.xml" 'sitemap URL in robots.txt'
else
  expect_text $'\n'"$robots"$'\n' $'\nDisallow: /\n' 'staging robots policy'
fi
echo "PASS sitemap and robots"

if ! $public; then
  invalid_status=$(curl --silent --show-error --max-time 10 --output /dev/null \
    --write-out '%{http_code}' --header 'Host: invalid.example' "$origin/")
  test "$invalid_status" = 403
  echo "PASS host validation"
fi

expect_status /cases/missing 404
echo "PASS unknown case"
expect_status /admin 302
echo "PASS private admin"
