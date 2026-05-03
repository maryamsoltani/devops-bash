#!/bin/bash

if [ $# -eq 0 ]; then
    echo "Error: No folder name provided"
    echo "Usage: ./dirs.sh <folder_name>"
    exit 1
fi

folder="$1"

# Check if the folder exists and is a directory
if [ -d "$folder" ]; then
    ls -la "$folder"
else
    echo "Error: Folder '$folder' does not exist"
    exit 1
fi