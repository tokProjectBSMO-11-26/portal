#!/usr/bin/env bash
# Раздел 5.2: допускаются только main, feature/<номер>-<2–4 слова>, release/X.Y, hotfix/<номер>-<2–4 слова>.
set -euo pipefail
b="${1:?имя ветки}"
re='^(main|release/[0-9]+\.[0-9]+|(feature|hotfix)/[0-9]+-[a-z0-9]+(-[a-z0-9]+){1,3})$'
if [[ "$b" =~ $re ]]; then echo "Имя ветки в порядке: $b"; else echo "::error::Недопустимое имя ветки: $b"; exit 1; fi
