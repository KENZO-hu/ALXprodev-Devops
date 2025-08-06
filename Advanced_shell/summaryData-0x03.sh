#!/bin/bash
OUTPUT_DIR="pokemon_data"
REPORT="pokemon_report.csv"

echo "Name,Height (m),Weight (kg)" > "$REPORT"

for file in "$OUTPUT_DIR"/*.json; do
    NAME=$(jq -r '.name' "$file" | sed 's/.*/\u&/')
    HEIGHT=$(jq -r '.height' "$file" | awk '{print $1/10}')
    WEIGHT=$(jq -r '.weight' "$file" | awk '{print $1/10}')
    echo "$NAME,$HEIGHT,$WEIGHT" >> "$REPORT"
done

AVG_HEIGHT=$(awk -F',' 'NR>1{sum+=$2;count++} END{print sum/count}' "$REPORT")
AVG_WEIGHT=$(awk -F',' 'NR>1{sum+=$3;count++} END{print sum/count}' "$REPORT")

echo -e "\nCSV Report generated at: $REPORT"
cat "$REPORT"
echo -e "\nAverage Height: $AVG_HEIGHT m"
echo "Average Weight: $AVG_WEIGHT kg"
