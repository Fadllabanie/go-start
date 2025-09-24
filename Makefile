# Go Start Boilerplate Makefile

.PHONY: help start dev build run clean test mod deps fmt vet check install kill-port dev-auto setup-db

# Default target
help:
	@echo "Available commands:"
	@echo "  start      - Start the development server"
	@echo "  dev        - Start the development server (alias for start)"
	@echo "  dev-auto   - Start with auto-restart and hot reloading"
	@echo "  setup-db   - Create MySQL database"
	@echo "  build      - Build the application"
	@echo "  run        - Run the built application"
	@echo "  clean      - Clean build artifacts"
	@echo "  kill-port  - Kill processes on port 8080"
	@echo "  test       - Run tests"
	@echo "  mod        - Tidy go modules"
	@echo "  deps       - Download dependencies"
	@echo "  fmt        - Format code"
	@echo "  vet        - Run go vet"
	@echo "  check      - Run fmt, vet, and test"
	@echo "  install    - Download and tidy dependencies"

# Kill existing processes and start development server
start:
	@echo "🛑 Killing existing processes..."
	@./scripts/kill-port.sh 8080
	@echo "🚀 Starting development server..."
	go run cmd/api/main.go

# Alias for start
dev: start

# Start with auto-restart and hot reloading
dev-auto:
	@./scripts/dev-auto.sh

# Setup database
setup-db:
	@./scripts/setup-db.sh

# Kill processes on port
kill-port:
	@./scripts/kill-port.sh 8080

# Build the application
build:
	@mkdir -p bin
	go build -o bin/api cmd/api/main.go

# Run the built application
run: build
	./bin/api

# Clean build artifacts
clean:
	rm -rf bin/ tmp/

# Run tests
test:
	go test ./...

# Tidy go modules
mod:
	go mod tidy

# Download dependencies
deps:
	go mod download

# Format code
fmt:
	go fmt ./...

# Run go vet
vet:
	go vet ./...

# Run all checks
check: fmt vet test

# Install dependencies
install: deps mod
