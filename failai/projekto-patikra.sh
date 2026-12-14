#!/usr/bin/env bash

if [[ $# -ne 3 ]]; then
	echo"Naudojimas $0 <aplankas> <failas1> <failas2>"
	exit 1
fi

if [[ -d $1 && -f "$1/$2" && -f "$1/$3" ]]; then
	echo "Projektas paruostas"
	exit 0
else
	echo "Truksta projekto aplankalo arba failu"
	exit 1
fi

