#!/bin/bash
set -e
echo "==> Verification .env"
if [ ! -f .env ]; then
  echo "ERREUR: .env manquant ! Copie .env.example en .env"
  exit 1
fi
echo "==> Mise a jour + Docker"
sudo apt update && sudo apt install -y docker.io docker-compose-v2
echo "==> Lancement"
docker compose -f compose.json up -d --build
docker ps
