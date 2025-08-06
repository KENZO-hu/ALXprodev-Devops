#!/bin/bash
URL="https://pokeapi.co/api/v2/pokemon/pikachu"
OUTPUT="data.json"
ERROR_FILE="errors.txt"

response=$(curl -s -o "$OUTPUT" -w "%{http_code}" "$URL")
if [ "$response" -ne 200 ]; then
    echo "Error fetching data for Pikachu. HTTP Code: $response" >> "$ERROR_FILE"
    exit 1
fi
echo "Data saved to $OUTPUT ✅"
