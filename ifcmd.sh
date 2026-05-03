#!/bin/bash

# Check if a number was passed in
if [ -z "$1" ]; then
    echo "Error: Please provide a number as a command line argument"
    echo "Usage: ./ifcmd.sh <number>"
    exit 1
fi

# Check if the input is actually a number
if ! [[ "$1" =~ ^-?[0-9]+$ ]]; then
    echo "Error: '$1' is not a valid number"
    exit 1
fi

# Check if even or odd using modulo
if [ $(($1 % 2)) -eq 0 ]; then
    echo "even"
else
    echo "odd"
fi
