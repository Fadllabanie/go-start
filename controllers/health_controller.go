package controllers

import (
	"net/http"
	"time"

	"go-start/database"
	"github.com/gin-gonic/gin"
)

type HealthController struct{}

func NewHealthController() *HealthController {
	return &HealthController{}
}

type HealthResponse struct {
	Status    string    `json:"status"`
	Timestamp time.Time `json:"timestamp"`
	Uptime    string    `json:"up_time"`
	Version   string    `json:"version"`
	Database  string    `json:"database"`
}

func (hc *HealthController) HealthCheck(c *gin.Context) {
	dbStatus := "Connected"
	if err := database.TestConnection(); err != nil {
		dbStatus = "Disconnected"
	}

	response := HealthResponse{
		Status:    "OK",
		Timestamp: time.Now(),
		Uptime:    "Running",
		Version:   "1.0.0",
		Database:  dbStatus,
	}

	c.JSON(http.StatusOK, gin.H{
		"success": true,
		"message": "Service is healthy",
		"data":    response,
	})
}
