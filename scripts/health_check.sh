#!/bin/bash

URL="http://localhost:5000/health"

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$URL")

if [ "$HTTP_CODE" = "200" ]; then
    echo "$TIMESTAMP | Application is UP | HTTP $HTTP_CODE"
else
    echo "$TIMESTAMP | Application is DOWN | HTTP $HTTP_CODE"
fi
