#!/bin/bash
echo "=== Startowanie Microcks ==="
docker-compose up -d
echo ""
echo "Czekam na Microcks..."
until curl -s http://localhost:8585/api/health > /dev/null 2>&1; do
  sleep 2
  echo "  ...jeszcze moment"
done
echo "✓ Microcks gotowy: http://localhost:8585"
