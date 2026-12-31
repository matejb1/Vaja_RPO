#!/bin/sh
# Prepiše vrednosti v config.json z env spremenljivkami z enakim imenom (če so nastavljene, tudi prazne).
# Nginx slika samodejno požene vse skripte v /docker-entrypoint.d/ pred zagonom nginxa.
set -e

config=/usr/share/nginx/html/config.json

jq 'with_entries(.value = (env[.key] // .value))' "$config" > /tmp/config.json
mv /tmp/config.json "$config"

echo "config.json:"
cat "$config"
