#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <port>"
    exit 1
fi

PORT=$1
IP_ADDR=$(hostname -I | awk '{print $1}')

echo "--- Suggested SSH Tunnel Command ---"
echo "To access port $PORT from your host machine, run this command in your HOST terminal:"
echo ""
echo "ssh -o IdentitiesOnly=yes -L $PORT:localhost:$PORT ubuntu@$IP_ADDR"
echo ""
echo "Note: Added '-o IdentitiesOnly=yes' to prevent 'too many authentication failures' errors."
