package controllers

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

type WelcomeController struct{}

func NewWelcomeController() *WelcomeController {
	return &WelcomeController{}
}

type WelcomeResponse struct {
	Message string `json:"message"`
	App     string `json:"app"`
	Version string `json:"version"`
}

func (wc *WelcomeController) Welcome(c *gin.Context) {
	response := WelcomeResponse{
		Message: "Welcome to Go Start API",
		App:     "Go Start Boilerplate",
		Version: "1.0.0",
	}

	c.JSON(http.StatusOK, gin.H{
		"success": true,
		"message": "Welcome to the API",
		"data":    response,
	})
}
