#!/bin/bash

text=$1
if [[ $text =~ ^.?[0-9]*[.,]?[0-9]+$ ]]; then
    echo "It is a number"
    exit 1
else
    echo "$text"
fi
