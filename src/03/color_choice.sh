#!/bin/bash

column1_background=$1
column1_font_color=$2
column2_background=$3
column2_font_color=$4

WHITE='\033[0;37m'
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
BLACK='\033[0;30m'
NC='\033[0m'

case $column1_background in
    1) column1_background='\033[47m';;
    2) column1_background='\033[41m';;
    3) column1_background='\033[42m';;
    4) column1_background='\033[44m';;
    5) column1_background='\033[45m';;
    6) column1_background='\033[40m';;
esac

case $column1_font_color in
   1) column1_font_color=$WHITE;;
   2) column1_font_color=$RED;;
   3) column1_font_color=$GREEN;;
   4) column1_font_color=$BLUE;;
   5) column1_font_color=$PURPLE;;
   6) column1_font_color=$BLACK;;
esac

case $column2_background in
    1) column2_background='\033[47m';;
    2) column2_background='\033[41m';;
    3) column2_background='\033[42m';;
    4) column2_background='\033[44m';;
    5) column2_background='\033[45m';;
    6) column2_background='\033[40m';;
esac

case $column2_font_color in
   1) column2_font_color=$WHITE;;
   2) column2_font_color=$RED;;
   3) column2_font_color=$GREEN;;
   4) column2_font_color=$BLUE;;
   5) column2_font_color=$PURPLE;;
   6) column2_font_color=$BLACK;;
esac
