#!/bin/sh

set -eu

echo "Starting automated infrastructure validation..."

# Check if the web server responds
if ! response=$(docker exec test-client wget -qO- -T 5 http://web); then
    echo "FAIL: Web server is unreachable."
    exit 1
fi

echo "PASS: Web server is reachable."

# Verify the webpage content
if printf '%s\n' "$response" | grep -Fq "Terraform and Docker Deployment Successful"; then
    echo "PASS: Correct webpage content received."
else
    echo "FAIL: Unexpected webpage content."
    exit 1
fi

# Verify the health-check page
if ! health=$(docker exec test-client wget -qO- -T 5 http://web/health.html); then
    echo "FAIL: Health-check page is unreachable."
    exit 1
fi

if printf '%s\n' "$health" | grep -Fq "STATUS: HEALTHY"; then
    echo "PASS: Health check successful."
else
    echo "FAIL: Health check unsuccessful."
    exit 1
fi

echo "SUCCESS: All infrastructure tests passed."
exit 0
