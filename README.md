# Go Start Boilerplate

A simple Go boilerplate project with Laravel-like structure for quick API development.

## Features

- Environment configuration (.env)
- Config management
- Controllers structure
- Routes management
- MySQL database connection with GORM
- Welcome API endpoint
- Health check API endpoint with database status
- **Auto-restart on code changes**
- **Automatic port management**
- **Hot reloading with Air**

## Project Structure

```
go-start/
├── cmd/
│   └── api/
│       └── main.go          # Application entry point
├── config/
│   └── config.go           # Configuration management
├── controllers/
│   ├── health_controller.go # Health check controller
│   └── welcome_controller.go # Welcome controller
├── database/
│   └── database.go         # Database connection
├── routes/
│   └── routes.go           # Route definitions
├── scripts/
│   ├── dev.sh              # Basic development script
│   ├── dev-auto.sh         # Auto-restart development script
│   ├── kill-port.sh        # Kill processes on port
│   └── watch.sh            # File watcher script
├── utils/
│   └── response.go          # Response utilities
├── .env                    # Environment variables
├── .env.example           # Environment variables template
├── .air.toml              # Air configuration for hot reloading
├── go.mod                 # Go module file
├── Makefile               # Make commands
├── package.json           # Package commands (npm-like)
└── README.md              # This file
```

## Quick Start

### 🚀 **Recommended: Auto-restart Development**
```bash
make dev-auto    # Starts with hot reloading and auto-restart
```

### 🔄 **Manual Restart (Kills existing processes)**
```bash
make start       # Kills existing processes and starts server
make dev         # Alias for start
```

### 📦 **Using npm-like commands**
```bash
npm run dev-auto # Auto-restart with hot reloading
npm run start    # Manual restart
```

### 🛑 **Kill processes manually**
```bash
make kill-port   # Kill processes on port 8080
npm run kill-port # Same as above
```

## Available Commands

### 🔥 **Development Commands**
- `make dev-auto` - **Start with auto-restart and hot reloading (RECOMMENDED)**
- `make start` - Kill existing processes and start server
- `make dev` - Alias for start
- `make kill-port` - Kill processes on port 8080

### 📦 **Build Commands**
- `make build` - Build the application
- `make run` - Run the built application
- `make clean` - Clean build artifacts

### 🔧 **Utility Commands**
- `make test` - Run tests
- `make mod` - Tidy go modules
- `make deps` - Download dependencies
- `make fmt` - Format code
- `make vet` - Run go vet
- `make check` - Run all checks
- `make install` - Download and tidy dependencies

### 📋 **Package.json Commands (npm-like)**
All make commands are available as npm scripts:
- `npm run dev-auto` - Auto-restart with hot reloading
- `npm run start` - Manual restart
- `npm run kill-port` - Kill processes
- `npm run build` - Build application
- `npm run test` - Run tests
- And more...

## 🔄 **Auto-Restart Features**

### **Hot Reloading with Air**
- Automatically restarts server when code changes
- Fast compilation and restart
- Excludes test files and temporary files
- Configurable via `.air.toml`

### **Port Management**
- Automatically kills existing processes on port 8080
- Prevents "address already in use" errors
- Safe process termination

### **File Watching**
- Watches for changes in `.go` files
- Excludes log files and temporary files
- Supports multiple file watchers (fswatch, inotify)

## Configuration

1. Copy environment template:
```bash
cp .env.example .env
```

2. Configure your database settings in `.env`:
```
DB_HOST=localhost
DB_PORT=3306
DB_USERNAME=root
DB_PASSWORD=your_password
DB_DATABASE=go_start_db
```

## API Endpoints

- `GET /` - Welcome message
- `GET /api/` - Welcome message (API version)
- `GET /api/health` - Health check (includes database status)

## Example Responses

### Welcome Endpoint
```json
{
  "success": true,
  "message": "Welcome to the API",
  "data": {
    "message": "Welcome to Go Start API",
    "app": "Go Start Boilerplate",
    "version": "1.0.0"
  }
}
```

### Health Check Endpoint
```json
{
  "success": true,
  "message": "Service is healthy",
  "data": {
    "status": "OK",
    "timestamp": "2024-01-01T00:00:00Z",
    "uptime": "Running",
    "version": "1.0.0",
    "database": "Connected"
  }
}
```

## Dependencies

- **Gin** - HTTP web framework
- **GORM** - ORM library
- **MySQL Driver** - MySQL database driver
- **Godotenv** - Environment variable loader
- **Air** - Hot reloading tool (auto-installed)

## Development Workflow

1. **Start development with auto-restart:**
   ```bash
   make dev-auto
   ```

2. **Make changes to your code** - Server automatically restarts

3. **Test endpoints:**
   ```bash
   curl http://localhost:8080/api/health
   ```

4. **Stop server:** Press `Ctrl+C`

## Troubleshooting

### Port Already in Use
```bash
make kill-port    # Kill existing processes
make start        # Start fresh
```

### Install File Watchers (Optional)
```bash
# macOS
brew install fswatch

# Linux
sudo apt-get install inotify-tools
```

The project now includes comprehensive auto-restart functionality that prevents port conflicts and automatically restarts when you make code changes!
