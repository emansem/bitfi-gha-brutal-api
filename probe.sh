#!/bin/bash
TOKEN=$(jq -r .access_token /tmp/kilo/run6/token-1420.json)
probe(){ local name="$1" url="$2" auth="$3"; local out; local t0=$(date +%s%3N); if [ "$auth" = "1" ]; then out=$(curl -sS -m 12 -o /tmp/kilo/run6/gha7-brutal-api/.pbody -w '%{http_code} %{time_total} %{size_download}' -H "Authorization: Bearer $TOKEN" "$url" 2>&1); else out=$(curl -sS -m 12 -o /tmp/kilo/run6/gha7-brutal-api/.pbody -w '%{http_code} %{time_total} %{size_download}' "$url" 2>&1); fi; printf '%s %s %s | %s\n' "$(date -u +%H:%M:%S)" "$name" "$out" "$(head -c 180 /tmp/kilo/run6/gha7-brutal-api/.pbody | tr '\n' ' ')"; }
probe health https://bitfi-api.onrender.com/health 0
probe landing https://bitfi-api.onrender.com/public/landing-stats 0
probe meprofile https://bitfi-api.onrender.com/me/profile 1
probe adminme https://bitfi-api.onrender.com/admin/me 1
