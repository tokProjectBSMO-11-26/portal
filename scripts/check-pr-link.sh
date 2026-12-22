#!/usr/bin/env bash
# Связь PR с историей или дефектом: в описании должна быть строка «Closes #<номер>».
set -euo pipefail
body="${PR_BODY:-}"
if grep -Eq '(Closes|Fixes|Resolves) #[0-9]+' <<<"$body"; then echo "Ссылка на issue есть"; else echo "::error::В описании PR нет «Closes #<номер>»"; exit 1; fi
