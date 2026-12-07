#!/usr/bin/env bash
set -euo pipefail

RESPONSE=$(docker exec test-client wget -qO- http://web)

if echo "$RESPONSE" | grep -q "Terraform Nginx Validation Ok"; then
    echo "Test Successful"
    exit 0
else
    echo "Test Unsuccessful"
    exit 1
fi
