#!/usr/bin/env bash

git status

read -r -p "Testi? (y/n): " option

case $option in
	[Yy]*) 
		read -r -p "commit zinute: " commit_message
		git add .
		git commit -m "$commit_message"
		git push
		;;
	[Nn]*) exit 1;;
esac


