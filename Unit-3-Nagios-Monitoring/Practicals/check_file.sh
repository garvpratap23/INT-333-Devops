#!/bin/bash

TARGET="$1"

if [ -z "$TARGET" ]; then
    echo "UNKNOWN - missing file path argument"
    exit 3
fi

if [ -f "$TARGET" ]; then
    echo "OK - $TARGET is present"
    exit 0
else
    echo "CRITICAL - $TARGET not found"
    exit 2
fi
