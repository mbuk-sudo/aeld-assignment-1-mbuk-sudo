#!/bin/sh
# Write a string to a file, creating the path if it does not exist
# and overwriting any existing file.
# Usage: writer.sh <writefile> <writestr>

if [ $# -lt 2 ]
then
	echo "Error: missing arguments" >&2
	echo "Usage: $0 <writefile> <writestr>" >&2
	exit 1
fi

writefile=$1
writestr=$2

if ! mkdir -p "$(dirname "$writefile")"
then
	echo "Error: could not create the directory for $writefile" >&2
	exit 1
fi

if ! printf '%s\n' "$writestr" > "$writefile"
then
	echo "Error: could not create file $writefile" >&2
	exit 1
fi
