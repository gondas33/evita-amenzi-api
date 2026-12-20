#!/bin/sh
# Usage: EVITA_API_KEY=your_key sh examples/curl.sh [PLATE]
# B123ABC is the free test plate.
PLATE="${1:-B123ABC}"
curl -sS -X POST https://api.evita-amenzi.ro/api/v1/car-details \
  -H "Content-Type: application/json" \
  -H "X-API-Key: ${EVITA_API_KEY:?set EVITA_API_KEY}" \
  -d "{\"plate_number\":\"$PLATE\"}"
echo
