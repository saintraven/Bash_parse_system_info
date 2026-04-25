#!/bin/bash

case $column1_background in
    1) column1_background='\033[47m';;
    2) column1_background='\033[41m';;
    3) column1_background='\033[42m';;
    4) column1_background='\033[44m';;
    5) column1_background='\033[45m';;
    6) column1_background='\033[40m';;
esac

case $column1_font_color in
   1) column1_font_color='\033[37m';;
   2) column1_font_color='\033[31m';;
   3) column1_font_color='\033[32m';;
   4) column1_font_color='\033[34m';;
   5) column1_font_color='\033[35m';;
   6) column1_font_color='\033[30m';;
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
   1) column2_font_color='\033[37m';;
   2) column2_font_color='\033[31m';;
   3) column2_font_color='\033[32m';;
   4) column2_font_color='\033[34m';;
   5) column2_font_color='\033[35m';;
   6) column2_font_color='\033[30m';;
esac
