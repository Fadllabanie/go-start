#!/bin/bash

# Auto-restart development script for Go Start Boilerplate

set -e

PORT=${SERVER_PORT:-8080}
PROCESS_NAME="go run cmd/api/main.go"

# Function to kill existing process
kill_existing() {
    echo "🔍 Checking for existing processes on port $PORT..."
    
    # Kill processes using the port
    PID=$(lsof -ti:$PORT 2>/dev/null || true)
    if [ ! -z "$PID" ]; then
        echo "🛑 Killing process $PID on port $PORT"
        kill -9 $PID 2>/dev/null || true
        sleep 1
    fi
    
    # Kill any existing go run processes
    pkill -f "$PROCESS_NAME" 2>/dev/null || true
    sleep 1
}

# Function to start server
start_server() {
    echo "🚀 Starting Go Start Boilerplate Development Server..."
    
    # Check if .env file exists
    if [ ! -f .env ]; then
        echo "⚠️  .env file not found, creating default..."
        cp .env.example .env 2>/dev/null || echo "No .env.example found"
    fi
    
    # Install dependencies if needed
    if [ ! -f go.sum ]; then
        echo "📦 Installing dependencies..."
        go mod tidy
    fi
    
    echo "🔥 Starting server on http://localhost:$PORT"
    echo "📋 Available endpoints:"
    echo "   GET  /              - Welcome message"
    echo "   GET  /api/          - Welcome message (API)"
    echo "   GET  /api/health    - Health check"
    echo ""
    echo "🔄 Auto-restart enabled - server will restart on file changes"
    echo "Press Ctrl+C to stop the server"
    echo ""
    
    # Start with air for hot reloading
    if command -v air &> /dev/null; then
        echo "🔥 Using Air for hot reloading..."
        air
    else
        echo "⚠️  Air not found, using basic restart..."
        go run cmd/api/main.go
    fi
}

# Function to install air if not present
install_air() {
    if ! command -v air &> /dev/null; then
        echo "📦 Installing Air for hot reloading..."
        go install github.com/air-verse/air@latest
    fi
}

# Main execution
echo "🎯 Go Start Boilerplate - Auto Development Server"
echo "=================================================="

# Kill any existing processes
kill_existing

# Install air if needed
install_air

# Start the server
start_server
