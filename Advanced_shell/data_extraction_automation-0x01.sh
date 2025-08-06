#!/bin/bash
FILE="data.json"
if [ ! -f "$FILE" ]; then
    echo "Data file not found!"
    exit 1
fi

NAME=$(jq -r '.name' "$FILE" | sed 's/.*/\u&/')
HEIGHT=$(jq -r '.height' "$FILE" | awk '{print $1/10}')
WEIGHT=$(jq -r '.weight' "$FILE" | awk '{print $1/10}')
TYPE=$(jq -r '.types[0].type.name' "$FILE" | sed 's/.*/\u&/')

echo "$NAME is of type $TYPE, weighs ${WEIGHT}kg, and is ${HEIGHT}m tall."
