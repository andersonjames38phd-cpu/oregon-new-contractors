#!/usr/bin/env bash
# Oregon New Contractors - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~oregon-new-contractors"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. New residential general contractors from the last 14 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 14,
    "endorsements": [
      "residential general"
    ],
    "maxResults": 200
  }'

# 2. New contractors in the Portland metro this month (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 30,
    "counties": [
      "Multnomah",
      "Washington",
      "Clackamas"
    ],
    "maxResults": 200
  }'

# 3. New commercial contractors this quarter (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "registeredWithinDays": 90,
    "endorsements": [
      "commercial"
    ],
    "maxResults": 100
  }'
