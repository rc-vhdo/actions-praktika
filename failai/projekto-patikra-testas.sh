#!/usr/bin/env bash

S=./projekto-patikra.sh

PASS=0
FAIL=0

$S "projektas" "README.md" "config.txt" > /dev/null

if [[ $? -eq 0 ]]; then
	echo "✅<projektas> <README.md> <config.txt> ok"
	(( PASS++ ))
else
	echo "❌<projektas> <README.md> <config.txt> ne ok"
fi

$S "project" "MEREAD.md" "txt.config" > /dev/null

if [[ $? -eq 1 ]]; then
	echo "✅neegzistuojantis aplankas grazina 1 ok"
	(( PASS++ ))
else
	echo "❌neegzistuojantis aplankas grazina 1 ne ok"
fi

echo "$PASS / $((PASS+FAIL))"
