#!/usr/bin/env bash

S=./failai/failo-patikra.sh
PASS=0
FAIL=0

OUT=$("$S" README.md 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'Failas yra: README.md' ] && [ "$KODAS" -eq 0 ]; then
	echo "✅Failas egzistuoja"
	PASS=$((PASS + 1))
else
	echo "❌Failas egzistuoja (kodas $KODAS): $OUT"
	FAIL=$((FAIL + 1))
fi

echo "Islaikyta testu: $PASS / $((PASS + FAIL))"
