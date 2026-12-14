#!/usr/bin/env bash
# Capital Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/capital/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.capital.fr/votre-retraite/pension-revalorisee-en-2027-les-pensions-des-retraites-seront-indexees-assure-jean-philippe-tanguy-1532452
