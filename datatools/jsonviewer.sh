#!/bin/bash

FILENAME=$1
TMPJSONFILE="/tmp/jsonviewer_temp.json"

if [ -z "$FILENAME" ]; then
  echo "Error: Missing file name"
  exit 1
fi

if [ ! -f "$FILENAME" ]; then
  echo "Error: File not found: $FILENAME"
  exit 1
fi

# Write the formatted JSON to a temporary file and open it with jq for viewing
cat "$FILENAME" | jq > "$TMPJSONFILE"

# View file in VSCode
code "$TMPJSONFILE"

exit 0