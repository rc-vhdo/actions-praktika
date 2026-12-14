#!/usr/bin/env bash

PAVYKO=0
NEPAVYKO=0
KODAS=0
./http-status.sh 200 2>/dev/null || KODAS=$?

if  [[ $KODAS -eq 0 ]]; then
	echo "200 patikra pavyko"
	(( PAVYKO++ ))
else
	echo "200 patikra nepavyko"
	exit 1
	(( NEPAVYKO ++ ))
fi

./http-status.sh 500 2>/dev/null || KODAS=$?

if  [[ $KODAS -ne 1 ]]; then
	echo "500 patikra pavyko: $?"
	(( PAVYKO++ ))
else
	echo "500 patikra nepavyko: $?"
	exit 1
	(( NEPAVYKO ++ ))
fi

echo "pavyko $PAVYKO is $(( PAVYKO + NEPAVYKO ))"
