#!/bin/bash
POKEMONS=("bulbasaur" "ivysaur" "venusaur" "charmander" "charmeleon")
OUTPUT_DIR="pokemon_data"
ERROR_FILE="errors.txt"

mkdir -p "$OUTPUT_DIR"

for pokemon in "${POKEMONS[@]}"; do
    echo "Fetching data for $pokemon..."
    for attempt in {1..3}; do
        response=$(curl -s -o "$OUTPUT_DIR/$pokemon.json" -w "%{http_code}" "https://pokeapi.co/api/v2/pokemon/$pokemon")
        if [ "$response" -eq 200 ]; then
            echo "Saved data to $OUTPUT_DIR/$pokemon.json ✅"
            break
        else
            echo "Attempt $attempt failed for $pokemon (HTTP $response)"
            if [ "$attempt" -eq 3 ]; then
                echo "$pokemon fetch failed after 3 attempts" >> "$ERROR_FILE"
            fi
            sleep 1
        fi
    done
    sleep 1
done
