#!/bin/bash

# Usage: ./script.sh <filename>
# Description: Searches for lines starting with '##' and wraps them in blue ANSI escape codes.
#              Also searches for lines containing 'Example:' and wraps them in green ANSI escape codes.
# Requirements: sed

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

input_file="$1"

if [ ! -f "$input_file" ]; then
    echo "Error: File not found."
    exit 1
fi

sed -e 's/^##.*/\x1b[34m&\x1b[0m/' -e 's/.*Example:.*/\x1b[32m&\x1b[0m/' "$input_file"