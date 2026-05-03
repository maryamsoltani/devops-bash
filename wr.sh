#!/bin/bash

# Check that exactly 3 parameters were passed in
if [ $# -ne 3 ]; then
    echo "Error: 3 parameters required"
    echo "Usage: ./wr.sh <text> <folder> <number 2-8>"
    exit 1
fi

text="$1"
folder="$2"
number="$3"

# Check that the third parameter is a number between 2 and 8
if ! [[ "$number" =~ ^[0-9]+$ ]]; then
    echo "Error: Third parameter must be a number"
    exit 1
fi

if [ "$number" -lt 2 ] || [ "$number" -gt 8 ]; then
    echo "Error: Number must be between 2 and 8"
    exit 1
fi

# Check if the folder already exists - if so, error and exit
if [ -d "$folder" ]; then
    echo "Error: Folder '$folder' already exists"
    exit 1
fi

# Create the folder
mkdir "$folder"

# Write the text into N files inside the folder
for ((i=1; i<=number; i++)); do
    echo "$text" > "$folder/file$i.txt"
done

echo "Created $number files in '$folder'"