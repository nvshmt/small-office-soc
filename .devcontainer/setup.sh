#!/bin/bash
# Author: Novi Sushmita
# Runs once after the Codespace is built. Waits for the Docker daemon, then makes the lab's TLS
# certificates if they are not there yet. Written so a hiccup here never breaks the Codespace:
# if it fails, Docker is still installed and you can run the same command by hand.
set -u

for i in $(seq 1 30); do
  docker info >/dev/null 2>&1 && break
  echo "waiting for docker... ($i)"
  sleep 2
done

certs=config/wazuh_indexer_ssl_certs
if [ -d "$certs" ] && [ -n "$(ls -A "$certs" 2>/dev/null)" ]; then
  echo "certificates already present, nothing to do"
else
  echo "generating the lab certificates..."
  docker compose -f generate-indexer-certs.yml run --rm generator
fi

echo "setup done. Start the lab from the repo root with:  docker compose up -d"
