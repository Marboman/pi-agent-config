#!/bin/bash

# Get the primary IP address of the VM
IP_ADDR=$(hostname -I | awk '{print $1}')

echo "--- VM Networking Status ---"
echo "VM IP Address: $IP_ADDR"
echo ""
echo "--- Listening TCP Ports ---"

# Use ss to find listening TCP ports. 
# We parse the Local Address:Port column.
ss -tunl | grep LISTEN | while read -r line; do
    # The Local Address:Port is the 5th column
    LOCAL_ADDR_PORT=$(echo "$line" | awk '{print $5}')
    
    # Extract port (it's the part after the last colon)
    PORT="${LOCAL_ADDR_PORT##*:}"
    # Extract IP (everything before the last colon)
    IP="${LOCAL_ADDR_PORT%:*}"

    if [[ "$IP" == "0.0.0.0" || "$IP" == "*" || "$IP" == "[::]" ]]; then
        echo "Port: $PORT (Listening on ALL interfaces - GOOD for tunneling)"
    else
        echo "Port: $PORT (Listening on $IP - might need localhost tunnel)"
    fi
done

echo ""
echo "--- Summary of Web Ports ---"
for port in 80 443 3000 5000 8000 8080 8888; do
    if ss -tunl | grep -q ":$port "; then
        echo "Web port $port is OPEN"
    fi
done
