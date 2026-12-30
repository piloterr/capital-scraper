#!/usr/bin/env bash
# Capital Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/capital/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.capital.fr/immobilier/leasing-immobilier-fonctionnement-cout-reel-et-risques-si-la-banque-dit-non-1532783
