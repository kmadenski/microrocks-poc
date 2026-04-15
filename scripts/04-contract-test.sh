#!/bin/bash
echo "=== Contract test: provider vs kontrakt ==="
echo "Testuje http://localhost:5001 przeciw kontraktowi Customers API:1.0"
echo ""
docker run --network host quay.io/microcks/microcks-cli:latest \
  microcks-cli test 'Customers API:1.0' \
    http://host.docker.internal:5001 \
    --microcksURL=http://host.docker.internal:8585/api \
    --runner=OPEN_API_SCHEMA \
    --waitFor=5sec
