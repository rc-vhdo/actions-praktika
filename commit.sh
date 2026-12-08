#!/usr/bin/env bash

if [[ ! $# -eq 1 ]]; then
	echo "naudojimas: $0 <'commit zinute'>"
	exit 2
fi

git status

read -r -p "Testi? (y/n): " option

if [[ $1 ]];then
	git add .
	git commit -m "$1"
	git push
else
	case $option in
		[Yy]*) 
			read -r -p "commit zinute: " commit_message
#			git add .
#			git commit -m "$commit_message"
#			git push
			;;
		[Nn]*) exit 1;;
	esac
fi

