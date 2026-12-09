#!/usr/bin/env bash

if [[ -f "$1" ]]; then
	echo "Failas yra: $1"
	exit 1
else
	echo "Failo nera: $1"
	exit 0
fi
