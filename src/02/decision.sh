#!/bin/bash

read -p "Do you want to save this info ? [Y/n] " ans

if [[ $ans = 'Y' || $ans =  'y' ]]
then
name=$(date '+%d_%m_%g_%H_%M_%S')
mv tmp.txt "$name".source
else
rm tmp.txt
echo "Some magic was done!"
fi
