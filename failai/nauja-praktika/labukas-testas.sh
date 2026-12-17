#!/usr/bin/env bash

KODAS=0
REZULTATAS=$(bash failai/nauja-praktika/labukas.sh Aiste) || KODAS=$?

if [[ $REZULTATAS="Labas, Aiste!" && $KODAS -eq 0 ]]; then
	echo "Pasisveikinimo testas pavyko"
	exit 0
else 
	echo "Pasisveikinimo testas nepavyko"
	exit 1
fi
