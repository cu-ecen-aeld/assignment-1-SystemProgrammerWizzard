#!/bin/bash

# Check arguments number
if [ $# -lt 2 ]
then
	echo "Error: Parameters not specified. Usage: ./finder.sh <filesdir> <searchstr>"
	exit 1
else
	filesdir=$1
	searchstr=$2
fi

# Check if filesdir is a directory
if [ -d "$filesdir" ]
then
	# Count number of files in directory and subdirectories
	X=$(find "$filesdir" -type f | wc -l)
	
	# Count number of matching lines
	Y=$(grep -r "$searchstr" "$filesdir" | wc -l)
	
	echo "The number of files are $X and the number of matching lines are $Y"
	exit 0
else
	echo "Error: $filesdir does not represent a directory on the filesystem"
	exit 1
fi
