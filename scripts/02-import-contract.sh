#!/bin/bash
echo "=== Import kontraktu do Microcks ==="
curl -X POST http://localhost:8585/api/artifact/upload \
  -F "file=@contracts/customers-api.yaml"
echo ""
echo "✓ Kontrakt zaimportowany"
echo "  Mock dostępny: http://localhost:8585/rest/Customers+API/1.0/customers/123"
