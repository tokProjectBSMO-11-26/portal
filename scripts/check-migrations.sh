#!/usr/bin/env bash
# Раздел 6.2: имя <ГГГГММДДччмм>_<Модуль>_<Описание>, у каждой миграции есть парный откат.
set -euo pipefail
fail=0
while IFS= read -r f; do
  n=$(basename "$f")
  if [[ ! "$n" =~ ^[0-9]{12}_[A-Z][A-Za-z]+_[A-Z][A-Za-z0-9]+\.(up|down)\.sql$ ]]; then
    echo "::error::Неверное имя миграции: $f"; fail=1
  fi
  if [[ "$n" == *.up.sql && ! -f "${f%.up.sql}.down.sql" ]]; then
    echo "::error::Нет парного отката для $f"; fail=1
  fi
done < <(find src -path '*/Migrations/*' -type f -name '*.sql' | sort)
[[ $fail -eq 0 ]] && echo "Миграции в порядке"
exit $fail
