package main

import (
	"log"

	"go-start/config"
	"go-start/database"
	"go-start/routes"
)

func main() {
	// Load configuration
	cfg := config.LoadConfig()

	// Connect to database
	database.ConnectDatabase()

	// Setup routes
	r := routes.SetupRoutes()

	// Start server
	log.Printf("Server starting on %s:%s", cfg.Server.Host, cfg.Server.Port)
	if err := r.Run(":" + cfg.Server.Port); err != nil {
		log.Fatal("Failed to start server:", err)
	}
}
