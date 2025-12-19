#!/bin/bash

# Check arguments number
if [ $# -lt 2 ]
then
	echo "Error: Parameters not specified. Usage: ./writer.sh <writefile> <writestr>"
	exit 1
fi

writefile=$1
writestr=$2

# Create directory path if it doesn't exist
writedir=$(dirname "$writefile")
mkdir -p "$writedir"

# Writes content to file
echo "$writestr" > "$writefile"

# Check if file created successfully
if [ $? -ne 0 ]
then
	echo "Error: Could not create file $writefile"
	exit 1
else
	exit 0
fi
