#!/bin/bash
# Author: Novi Sushmita
# Runs once after the Codespace is built. Nothing here is allowed to fail the build: every step
# that might be refused is followed by a note instead of an error, so Docker is always installed
# and you can finish any skipped step by hand.
set +e

echo "== raising vm.max_map_count for the Wazuh indexer =="
sudo sysctl -w vm.max_map_count=262144 || echo "note: could not set vm.max_map_count; the indexer may still start"

echo "== waiting for the Docker daemon =="
for i in $(seq 1 30); do
  docker info >/dev/null 2>&1 && break
  echo "  ...($i)"
  sleep 2
done

certs=config/wazuh_indexer_ssl_certs
if [ -d "$certs" ] && [ -n "$(ls -A "$certs" 2>/dev/null)" ]; then
  echo "== certificates already present =="
else
  echo "== generating the lab certificates =="
  docker compose -f generate-indexer-certs.yml run --rm generator || echo "note: cert generation failed; run that same command by hand before 'docker compose up -d'"
fi

echo "== setup done. Start the lab from the repo root:  docker compose up -d =="
exit 0
