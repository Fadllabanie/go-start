#!/bin/bash

# Development script for Go Start Boilerplate

set -e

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

# Start the server
echo "🔥 Starting server on http://localhost:8080"
echo "📋 Available endpoints:"
echo "   GET  /              - Welcome message"
echo "   GET  /api/          - Welcome message (API)"
echo "   GET  /api/health    - Health check"
echo ""
echo "Press Ctrl+C to stop the server"
echo ""

go run cmd/api/main.go
