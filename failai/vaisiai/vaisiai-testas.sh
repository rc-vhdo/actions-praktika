#!/usr/bin/env bash

S=./vaisiai.sh
PASS=0
FAIL=0

#OUT=$("$S" Obuolys Burokas)
./vaisiai.sh Obuolys Burokas 2>/dev/null || KODAS=$?

if [[ "$KODAS" -eq 0 ]]; then
  echo "✅ Du vaisiai"
  PASS=$((PASS + 1))
else
  echo "❌ Du vaisiai (kodas $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi
 

./vaisiai.sh Obuolys 2>/dev/null || KODAS=$?

if [[ "KODAS" -eq 0  ]]; then
	echo "✅pasirinktas vaisius: Obuolys"
	(( PASS++  ))
else
	echo "❌ oops, ne obuolys"
	exit 1
	(( FAIL++ ))
fi

echo "Kodas: $PASS / $((PASS + FAIL))"
