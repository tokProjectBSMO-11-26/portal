#!/usr/bin/env bash
# Тест-кейсы API (ТС-04), которые выполняет конвейер при развёртывании на Test.
# Результат — таблица на странице запуска; QA переносит его в прогон (ТС-11). Задание не падает: решение принимает QA.
set -uo pipefail
url="${1:?адрес}"; version="${2:-}"
out="${GITHUB_STEP_SUMMARY:-/dev/stdout}"
post() { curl -s -o /tmp/body -w '%{http_code}' -X POST "$url/api/readings/check" -H 'Content-Type: application/json' -d "$1"; }
row() { # тест-кейс, проверка, ожидаемо, фактически, пройден(0/1)
  if [[ "$5" == 1 ]]; then st="✅ пройден"; else st="❌ провален"; fi
  echo "| $1 | $2 | $3 | $4 | $st |" >> "$out"; }
{ echo "## Тест-кейсы API, версия ${version:-?}"; echo
  echo "| Тест-кейс | Проверка | Ожидаемый результат | Фактический результат | Итог |"
  echo "| --- | --- | --- | --- | --- |"; } >> "$out"

page=$(curl -s "$url/"); health=$(curl -s "$url/health")
ok=0; grep -q "Северный ток" <<<"$page" && grep -q '"ok"' <<<"$health" && ok=1
row TC-0101 "Главная и /health" "«Северный ток…», {\"status\":\"ok\"}" "${page:0:60}; ${health}" $ok

code=$(post '{"previousDay":100,"day":150,"previousNight":50,"night":70}'); body=$(cat /tmp/body)
ok=0; [[ "$code" == 200 ]] && grep -Eq '"accepted": *true' <<<"$body" && ok=1
row TC-0001 "Двухтарифное: день 100→150, ночь 50→70" "200, accepted: true" "$code, $body" $ok

code=$(post '{"previousDay":100,"day":140}'); body=$(cat /tmp/body)
ok=0; [[ "$code" == 200 ]] && grep -Eq '"accepted": *true' <<<"$body" && ok=1
row TC-0003 "Однотарифное: 100→140" "200, accepted: true" "$code, $body" $ok

code=$(post '{"previousDay":100,"day":90,"previousNight":50,"night":70}'); body=$(cat /tmp/body)
ok=0; [[ "$code" == 400 ]] && grep -q "Показание меньше предыдущего" <<<"$body" && ok=1
row TC-0002 "День 90 при прошлом 100" "400 и текст «Показание меньше предыдущего»" "$code, $body" $ok
echo >> "$out"
exit 0
