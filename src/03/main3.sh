#!/bin/bash

clear
for i in "$1" "$2" "$3" "$4"
do
    if [[ ! $i =~ ^[1-6]$ ]]
    then
        echo "Invalid parametr: '$i' - must be a single digit from 1 to 6"
        exit 1
    fi
done

for i in "$1" "$2" "$3" "$4"
do
    if [[ $i =~ ^[a-z]$ ]]
    then
        echo "Parametrs should be only digits"
        exit 1
    fi
done

if [[ "$1" -eq "$2" || "$3" -eq "$4" ]]
then
    echo "Font and background must be different"
    echo "Enter valid parametrs again"
    exit 1
fi

source color_choice.sh
source gathering_magic_color.sh
