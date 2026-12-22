#!/usr/bin/env bash
# Раздел 8.5: окно Prod — среда 01:00–04:00 МСК; заморозка 15–25 число, два последних дня месяца и 1-е число.
set -euo pipefail
export TZ=Europe/Moscow
dow=$(date +%u); hour=$((10#$(date +%H))); day=$((10#$(date +%d)))
last=$((10#$(date -d "$(date +%Y-%m-01) +1 month -1 day" +%d)))
reason=""
(( dow == 3 && hour >= 1 && hour < 4 )) || reason="вне окна (среда 01:00–04:00 МСК)"
if (( day >= 15 && day <= 25 )) || (( day >= last - 1 )) || (( day == 1 )); then reason="период заморозки ($day число)"; fi
if [[ -z "$reason" ]]; then echo "Окно открыто"; exit 0; fi
if [[ "${WINDOW_OVERRIDE:-false}" == "true" ]]; then
  echo "::warning::Внеплановое окно: $reason. Основание: ${OVERRIDE_REASON:-не указано}"; exit 0
fi
echo "::error::Развёртывание в Prod запрещено: $reason"; exit 1
