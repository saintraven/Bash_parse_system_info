#!/bin/bash

source colors.conf
source default.conf

column1_background=$(head -n1 colors.conf | cut -d"=" -f2)
column1_font_color=$(head colors.conf | sed -n '2p' | cut -d"=" -f2)
column2_background=$(head colors.conf | sed -n '3p' | cut -d"=" -f2)
column2_font_color=$(head colors.conf | sed -n '4p' | cut -d"=" -f2)

export flag=0

if [ -z "$column1_background" ]
then
    column1_background=$(head -n 1 default.conf | cut -d"=" -f2 | awk '{print $1}')
    export flag=1
fi

if [ -z "$column1_font_color" ]
then
    column1_font_color=$(head default.conf | sed -n '2p' | cut -d"=" -f2 | awk '{print $1}')
    export flag=1
fi

if [ -z "$column2_background" ]
then
    column2_background=$(head default.conf | sed -n '3p' | cut -d"=" -f2 | awk '{print $1}')
    export flag=1
fi
if [ -z "$column2_font_color" ]
then
    column2_font_color=$(head default.conf | sed -n '4p' | cut -d"=" -f2 | awk '{print $1}')
    export flag=1
fi

if [ $flag -eq 1 ]
then
    source default.conf
fi
