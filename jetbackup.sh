#!/bin/bash

ID=$(jetbackup5api -F listQueueGroups -D "type=1" | awk '
    /_id:/ {id=$2}
    /status: 101$/ {print id; exit}
')

if [[ -n "$ID" ]]; then
    echo "Found failed Queue Group ID: $ID"
    jetbackup5api -F rerunFailedQueueGroup -D "_id=$ID"
else
    echo "No Queue Group with status 101 found."
fi
