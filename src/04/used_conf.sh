#!/bin/bash


flag=$flag

echo " "
if [ "$flag" -eq 1 ]
then
    echo "used default.conf"
    echo "Column 1 background = 5 (purple)"
    echo "Column 1 font color = 3 (blue)"
    echo "Column 2 background = 5 (purple)"
    echo "Column 2 font color = 3 (blue)"
else
    echo "used colors.conf"
    echo "Column 1 background = 2 (red)"
    echo "Column 1 font color = 4 (blue)"
    echo "Column 2 background = 5 (purple)"
    echo "Column 2 font color = 1 (white)"
fi
