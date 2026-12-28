#!/usr/bin/env bash
# Copies this month's season (Indian calendar) to the images the README shows.
# Usage: ./season.sh            use today's date in India
#        ./season.sh monsoon    force a season
set -euo pipefail
cd "$(dirname "$0")"

month=$((10#${MONTH:-$(TZ=Asia/Kolkata date +%m)}))
case $month in
  2|3)     season=spring ;;
  4|5)     season=summer ;;
  6|7|8|9) season=monsoon ;;
  10|11)   season=autumn ;;
  *)       season=winter ;;
esac
season=${1:-$season}

for file in seasons/"$season"-*.svg; do
  name=${file#seasons/"$season"-}
  cp "$file" "$name"
done
echo "$season, checked $(TZ=Asia/Kolkata date +%Y-%m)" > seasons/current.txt
echo "Season: $season"
