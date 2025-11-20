#!/bin/bash

echo "-------------------hi $(echo $USER)-----------------------"
echo " Import/Export Database From mysql-server "
echo " github: Abolfzl80 "
echo " (if you want come to star it! Thanks:) "
echo "----------------------------------------"
echo 

exporttt(){
	read -p "user: " u
	if [ -z "$u" ]; then
		echo " enter a username plz "
		exit 1
	fi
	read -p "db name: " dbn
	if [ -z "$dbn" ]; then
		echo " enter a database name plz "
		exit 1
	fi
	read -p "dir for save it: example(/home/$(echo $USER)/Documents) defualt=$(pwd)" di
	if [ -z "$di" ]; then
		di=$(pwd)
	fi
	read -p "file name: example(db.sql)" fs
	if [ -z "$fs" ]; then
		fs=$dbn".sql"
	fi
	echo $(mysqldump -u $u -p $dbn >> $di/$fs)
	echo "Success export"
	echo "buy"
	exit 0
}

importtt(){
	read -p "user: " u
	if [ -z "$u" ]; then
		echo " enter a username plz "
		exit 1
	fi
	read -p "press db name: " dbn
	if [ -z "$dbn" ]; then
		echo " enter a database name plz "
		exit 1
	fi
	read -p "file sql you want import it: " fd
	if [ -z "$fd" ]; then
		echo " plz enter file sql name "
		exit 1
	fi
	echo $(mysql -u $u -p $dbn < $fd)
	echo "Success import"
	echo "buy"
	exit 0
}

errorrr(){
	echo " just press, import (i) or export (e)"
	exit 1
}

read -p " you want import or export? (i/e) " ie
echo

if [ "$ie" == "i" ]; then
	importtt
elif [ "$ie" == "e" ]; then
	exporttt
else
	errorrr
fi
