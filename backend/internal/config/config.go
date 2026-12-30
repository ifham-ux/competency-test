package config

import (
	"fmt"
	"os"

	"github.com/joho/godotenv"
)

type Config struct {
	Port         string
	ReqResAPIKey string
}

func LoadConfig() (*Config, error) {
	_ = godotenv.Load()

	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}

	apiKey := os.Getenv("REQRES_API_KEY")
	if apiKey == "" {
		return nil, fmt.Errorf("REQRES_API_KEY is not configured")
	}

	return &Config{
		Port:         port,
		ReqResAPIKey: apiKey,
	}, nil
}
