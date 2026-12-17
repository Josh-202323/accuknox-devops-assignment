#!/bin/bash

URL="${1:-http://localhost:4499}"

echo "================================"
echo "   APPLICATION HEALTH CHECK"
echo "================================"

echo "Checking: $URL"

if curl -fsS --max-time 5 "$URL" > /dev/null; then
    echo "STATUS: UP"
    echo "Application is responding successfully."
else
    echo "STATUS: DOWN"
    echo "Application is not responding."
    exit 1
fi

echo "================================"