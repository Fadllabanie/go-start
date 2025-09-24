package routes

import (
	"go-start/controllers"

	"github.com/gin-gonic/gin"
)

func SetupRoutes() *gin.Engine {
	r := gin.Default()

	// Initialize controllers
	healthController := controllers.NewHealthController()
	welcomeController := controllers.NewWelcomeController()

	// API routes
	api := r.Group("/api")
	{
		// Welcome route
		api.GET("/", welcomeController.Welcome)
		
		// Health check route
		api.GET("/health", healthController.HealthCheck)
	}

	// Root route
	r.GET("/", welcomeController.Welcome)

	return r
}
