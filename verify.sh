#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

cd "$ROOT_DIR"
docker compose up -d --build --wait --wait-timeout 180 >/dev/null

curl_retry() {
  local attempt
  for attempt in 1 2 3 4 5 6 7 8 9 10; do
    if "$@"; then
      return 0
    fi
    sleep 1
  done
  "$@"
}

curl_retry curl --fail --silent --show-error --noproxy '*' \
  --resolve "a1.com:18500:127.0.0.1" \
  "http://a1.com:18500/" | grep -q "Welcome to a1.com"

curl_retry curl --fail --silent --show-error --noproxy '*' \
  --resolve "b2.com:18500:127.0.0.1" \
  "http://b2.com:18500/" | grep -q "Welcome to b2.com"

curl_retry curl --fail --silent --show-error --noproxy '*' \
  --resolve "c3.com:18500:127.0.0.1" \
  "http://c3.com:18500/" | grep -q "Welcome to c3.com"

curl_retry curl --fail --silent --show-error --noproxy '*' \
  --resolve "a1.com:18580:127.0.0.1" \
  "http://a1.com:18580/" | grep -q "Welcome to a1.com"

curl_retry curl --fail --silent --show-error --noproxy '*' \
  --resolve "a1.com:18500:127.0.0.1" \
  "http://a1.com:18500/cgi-bin/test.py" | grep -q "TEST"

curl_retry curl --fail --silent --show-error --noproxy '*' \
  --resolve "a1.com:18500:127.0.0.1" \
  "http://a1.com:18500/cgi-bin/test.py" | grep -q ".----------------."

printf 'verify=ok project=05-apache-lab http=18500 http8080=18580\n'
