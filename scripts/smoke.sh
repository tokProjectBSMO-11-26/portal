#!/usr/bin/env bash
# Автоматическая часть дымового набора (TC-0101).
set -euo pipefail
url="${1:?адрес}"; expected="${2:-}"
curl -fsS "$url/health" | grep -q '"ok"'
page=$(curl -fsS "$url/")
grep -q "Северный ток" <<<"$page"
[[ -z "$expected" ]] || grep -q "$expected" <<<"$page"
echo "Дымовой набор пройден: $url"
