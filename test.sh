#!/usr/bin/env bash
set -euo pipefail

RESPONSE=$(docker exec test-client wget -qO- http://web)

if echo "$RESPONSE" | grep -q "Terraform Nginx Validation Ok"; then
    echo "Test Successful"
    echo "Response: $RESPONSE"
    exit 0
else
    echo "Test Unsuccessful"
    echo "Response: $RESPONSE"
    exit 1
fi
