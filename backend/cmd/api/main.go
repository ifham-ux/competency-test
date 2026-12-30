package main

import (
	"log"
	"net/http"
	"os"

	"competency-backend/internal/config"
	"competency-backend/internal/handlers"
	"competency-backend/internal/middleware"
	"competency-backend/internal/repositories"
	"competency-backend/internal/services"
)

func main() {
	cfg, err := config.LoadConfig()
	if err != nil {
		log.Fatal("Configuration error:", err)
	}

	userRepository := repositories.NewUserRepository(
		cfg.ReqResAPIKey,
	)

	userService := services.NewUserService(
		userRepository,
	)

	userHandler := handlers.NewUserHandler(
		userService,
	)

	mux := http.NewServeMux()

	mux.HandleFunc("/", func(
		w http.ResponseWriter,
		r *http.Request,
	) {
		if r.URL.Path != "/" {
			http.NotFound(w, r)
			return
		}

		w.Header().Set("Content-Type", "application/json")
		w.Write([]byte(`{
			"status": "ok",
			"message": "Competency API is running"
		}`))
	})

	mux.HandleFunc("/api/users", userHandler.GetUsers)

	mux.HandleFunc("/api/health", func(
		w http.ResponseWriter,
		r *http.Request,
	) {
		w.Header().Set("Content-Type", "application/json")
		w.Write([]byte(`{"status":"ok"}`))
	})

	mux.HandleFunc("/api/images/{filename}", handlers.GetAvatar)

	handler := middleware.CORSMiddleware(mux)

	port := os.Getenv("PORT")

	if port == "" {
		port = cfg.Port
	}

	if port == "" {
		port = "3000"
	}

	log.Println("Backend running on port", port)

	if err := http.ListenAndServe(":"+port, handler); err != nil {
		log.Fatal("Server error:", err)
	}
}
