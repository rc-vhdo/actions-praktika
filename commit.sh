#!/usr/bin/env bash


# patikrinu ar commit zinute yra skliausteliuose, t.y. ar yra tik vienas argumentas.
if [[  $# -gt 1 ]]; then
	echo "naudojimas: $0 '<commit zinute>'" >&2
	exit 2
fi

git status

read -r -p "Testi? (y/n): " option


	case $option in
		[Yy]*)
			if [[ $1 ]];then
        			git add .
        			git commit -m "$1"
        			git push
			else	
				read -r -p "commit zinute: " commit_message
				git add .
				git commit -m "$commit_message"
				git push
				
			fi
			;;
		[Nn]*) exit 1;;
	esac


