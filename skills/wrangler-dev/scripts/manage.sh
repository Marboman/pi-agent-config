#!/bin/bash

# Configuration
PORT=8787
LOG_FILE="wrangler_dev.log"
SERVICE_DIR="service"

case "$1" in
  start)
    if [[ "$2" =~ ^[0-9]+$ ]]; then
        MODE="--local"
        PORT="$2"
        SHIFT_COUNT=1
    elif [[ "$2" == "--local" || "$2" == "--remote" ]]; then
        MODE="$2"
        PORT=$PORT
        SHIFT_COUNT=2
    else
        MODE="--local"
        PORT=$PORT
        SHIFT_COUNT=1
    fi
    
    if [ "$MODE" == "--remote" ]; then
        echo "Starting wrangler in REMOTE mode..."
    else
        echo "Starting wrangler in LOCAL mode..."
    fi
    
    # Kill existing processes
    pkill -9 -f wrangler || true
    pkill -9 -f workerd || true
    sleep 1
    
    # Start wrangler
    cd "$SERVICE_DIR" || exit 1
    nohup npx wrangler dev --port "$PORT" "$MODE" > "$LOG_FILE" 2>&1 &
    
    echo "Wrangler is starting in the background on port $PORT."
    echo "Logs: $SERVICE_DIR/$LOG_FILE"
    echo "Port: $PORT"
    ;;

  stop)
    echo "Stopping wrangler and workerd..."
    pkill -9 -f wrangler || true
    pkill -9 -f workerd || true
    sleep 1
    echo "Stopped."
    ;;

  logs)
    echo "Tailing logs (Ctrl+C to stop)..."
    cd "$SERVICE_DIR" || exit 1
    tail -f "$LOG_FILE"
    ;;

  status)
    if lsof -i:"$PORT" >/dev/null 2>&1; then
      echo "Wrangler is RUNNING on port $PORT."
      lsof -i:"$PORT" | grep LISTEN
    else
      echo "Wrangler is NOT running."
    fi
    ;;

  *)
    echo "Usage: $0 {start [--local|--remote]|stop|logs|status}"
    exit 1
    ;;
esac
