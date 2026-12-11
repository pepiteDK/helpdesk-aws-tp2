#!/bin/bash
# Verifie que l'application repond via Nginx (jusqu'a 10 tentatives).
for i in {1..10}; do
  if curl -fsS http://127.0.0.1/health; then
    echo
    exit 0
  fi
  sleep 3
done
echo "HelpDesk ne repond pas sur /health" >&2
exit 1
