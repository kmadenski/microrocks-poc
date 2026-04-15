#!/bin/bash
echo "=== Test mocka (consumer perspective) ==="
echo ""
echo "GET /customers/123:"
curl -s http://localhost:8585/rest/Customers+API/1.0/customers/123 | python3 -m json.tool
echo ""
echo "POST /customers:"
curl -s -X POST http://localhost:8585/rest/Customers+API/1.0/customers \
  -H "Content-Type: application/json" \
  -d '{"name": "Anna Nowak", "pesel": "85020234567"}' | python3 -m json.tool
