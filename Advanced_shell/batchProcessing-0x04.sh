#!/bin/bash
POKEMONS=("bulbasaur" "ivysaur" "venusaur" "charmander" "charmeleon")
OUTPUT_DIR="pokemon_data_parallel"
mkdir -p "$OUTPUT_DIR"

fetch_pokemon() {
    pokemon=$1
    response=$(curl -s -o "$OUTPUT_DIR/$pokemon.json" -w "%{http_code}" "https://pokeapi.co/api/v2/pokemon/$pokemon")
    if [ "$response" -eq 200 ]; then
        echo "Saved data to $OUTPUT_DIR/$pokemon.json ✅"
    else
        echo "Failed to fetch $pokemon (HTTP $response)" >> errors.txt
    fi
}

for pokemon in "${POKEMONS[@]}"; do
    fetch_pokemon "$pokemon" &
done

wait
echo "All data fetched in parallel ✅"
