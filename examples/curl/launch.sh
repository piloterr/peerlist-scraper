#!/usr/bin/env bash
# Peerlist Launch API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./launch.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/peerlist/launch" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://peerlist.io/pvkarty/project/ext-watch
