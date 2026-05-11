#!/bin/bash

echo "Testing quota load..."

for i in {1..20}
do
  curl -X POST http://localhost:5000/events \
  -H "Content-Type: application/json" \
  -H "X-Tenant-ID: tenant-acme" \
  -d "{\"event\":\"$i\"}"

  echo ""
done

echo "Quota test completed."