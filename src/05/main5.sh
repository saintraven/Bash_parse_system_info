#!/bin/bash

clear
if [ -z $1 ]
then
    echo "You should give a parametr to the script"
    exit 1
fi

if [ ! -d $1 ]
then
    echo "You should give a valid path to the directory"
    echo"Try again"
    exit 1
fi

if [[ $1 =~ ^[0-9]+$ ]]
then
    echo "You should give a valid path"
    exit 1
fi


source def_var.sh
source print_info.sh

