#!/usr/bin/env bash

Path=$1

if [[ -d "$1" &&  -f $1/README.md && -f $1/planas.txt ]]; then
	echo "projektas paruostas"
else
	echo "projektas neparuostas"
	exit 1
fi

