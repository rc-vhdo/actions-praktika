#!/usr/bin/env bash

KODAS=0
grep -q -- "$1" "$2"
KODAS=$?

if [[ -n $1 && -f $2 && $KODAS -eq 0 ]]; then
	echo "zodis rastas"
else 
	echo "paieska nepavyko"
	exit 1
fi

