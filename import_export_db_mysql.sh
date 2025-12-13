#!/bin/bash


green='\e[32m'
blue='\e[34m'
red='\e[31m'
clear='\e[0m'

ColorGreen(){
	echo -ne $green$1$clear
}
ColorBlue(){
	echo -ne $blue$1$clear
}
ColorRed(){
	echo -ne $red$1$clear
}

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
	echo $(ColorGreen "Success export")
	echo $(ColorGreen "buy")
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
	echo $(ColorGreen "Success import")
	echo $(ColorGreen "buy")
}

errorrr(){
	echo $(ColorRed " just press, import (i), export (e), exit (ex)")
}

exittt(){
	echo
	echo $(ColorGreen "BYE:)")
	exit 0 
}

menu(){
	echo "-------------------hi $(echo $USER)-----------------------"
	echo $(ColorBlue " Import/Export Database From mysql-server ")
	echo $(ColorBlue " if you like it, star it! Thanks:) ")
	echo $(ColorBlue " github: Abolfzl80 ")
	echo "----------------------------------------"
	echo 

	echo -ne $(ColorBlue " you want import or export? 
	i : import,
	e : export,
	ex : exit,
	")

	read ie
	case $ie in
		i) importtt ; menu ;;
		e) exporttt ; menu ;;
		ex) exittt ;;
		*) errorrr ; menu ;;
	esac
}

menu