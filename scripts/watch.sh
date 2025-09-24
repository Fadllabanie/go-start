#!/bin/bash

# File watcher script for Go development

set -e

echo "👀 Starting file watcher for Go development..."

# Function to restart server
restart_server() {
    echo "🔄 File changed, restarting server..."
    ./scripts/kill-port.sh 8080
    sleep 1
    go run cmd/api/main.go &
    SERVER_PID=$!
    echo "🚀 Server restarted with PID: $SERVER_PID"
}

# Start initial server
restart_server

# Watch for changes
if command -v fswatch &> /dev/null; then
    echo "📁 Watching for file changes..."
    fswatch -o -r --exclude='.*\.(log|tmp)$' . | while read; do
        restart_server
    done
elif command -v inotifywait &> /dev/null; then
    echo "📁 Watching for file changes..."
    while inotifywait -r -e modify,create,delete --exclude='.*\.(log|tmp)$' .; do
        restart_server
    done
else
    echo "⚠️  No file watcher found. Install fswatch or inotify-tools for auto-restart."
    echo "   On macOS: brew install fswatch"
    echo "   On Linux: sudo apt-get install inotify-tools"
    echo "   Running without auto-restart..."
    wait
fi
