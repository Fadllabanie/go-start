#!/bin/bash

# Kill processes on specific port

PORT=${1:-8080}

echo "🔍 Checking for processes on port $PORT..."

PID=$(lsof -ti:$PORT 2>/dev/null || true)
if [ ! -z "$PID" ]; then
    echo "🛑 Killing process $PID on port $PORT"
    kill -9 $PID
    echo "✅ Process killed successfully"
else
    echo "ℹ️  No process found on port $PORT"
fi

# Also kill any go run processes
pkill -f "go run cmd/api/main.go" 2>/dev/null || true
