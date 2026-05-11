#!/bin/bash

echo "Testing unauthorized tenant access..."

curl -X POST http://localhost:5000/events \
-H "Content-Type: application/json" \
-H "X-Tenant-ID: hacker-company" \
-d '{"attack":"true"}'

echo ""
echo "ACL violation simulation completed."