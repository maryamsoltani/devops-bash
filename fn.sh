#!/bin/bash

add_three() {
    local number=$1
    local result=$((number + 3))
    echo "$result"
}

if [ -z "$1" ]; then
    echo "Error: Please provide a number as a command line argument"
    echo "Usage: ./fn.sh <number>"
    exit 1
fi
add_three "$1"