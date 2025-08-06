# Advanced Shell - Pokémon API Automation

This project automates data retrieval from the [Pokémon API](https://pokeapi.co/api/v2/pokemon/) using shell scripting.

## Project Structure
- `scripts/` : Contains all automation scripts.
- `pokemon_data/` : Data for multiple Pokémon.
- `pokemon_data_parallel/` : Data fetched using parallel processing.
- `data.json` : Pikachu API response.
- `errors.txt` : Logs failed requests.
- `pokemon_report.csv` : Generated CSV report of Pokémon height and weight.

## Scripts
1. **apiAutomation-0x00.sh** - Fetch data for Pikachu and save it to `data.json`.
2. **data_extraction_automation-0x01.sh** - Extract Pikachu's type, weight, and height.
3. **batchProcessing-0x02.sh** - Fetch data for multiple Pokémon and save in separate files.
4. **summaryData-0x03.sh** - Generate a CSV report from JSON files.
5. **batchProcessing-0x04.sh** - Fetch data for multiple Pokémon in parallel.

## Usage
```bash
chmod +x scripts/*.sh
./scripts/apiAutomation-0x00.sh
./scripts/data_extraction_automation-0x01.sh
./scripts/batchProcessing-0x02.sh
./scripts/summaryData-0x03.sh
./scripts/batchProcessing-0x04.sh
```
