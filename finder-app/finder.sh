#!/bin/sh
# Count the files under a directory, and the lines in them that contain a string.
# Usage: finder.sh <filesdir> <searchstr>

if [ $# -lt 2 ]
then
	echo "Error: missing arguments" >&2
	echo "Usage: $0 <filesdir> <searchstr>" >&2
	exit 1
fi

filesdir=$1
searchstr=$2

if [ ! -d "$filesdir" ]
then
	echo "Error: $filesdir is not a directory" >&2
	exit 1
fi

numfiles=$(find "$filesdir" -type f | wc -l)
numlines=$(grep -rhF -e "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $numfiles and the number of matching lines are $numlines"
