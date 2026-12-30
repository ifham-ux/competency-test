package handlers

import (
	"competency-backend/internal/models"
	"context"
	"encoding/json"
	"net/http"
	"strconv"
)

type UserService interface {
	GetUsers(
		ctx context.Context,
		page int,
		perPage int,
	) (*models.UserResponse, error)
}

type UserHandler struct {
	service UserService
}

func NewUserHandler(service UserService) *UserHandler {
	return &UserHandler{
		service: service,
	}
}

func writeJSON(
	w http.ResponseWriter,
	status int,
	data interface{},
) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	json.NewEncoder(w).Encode(data)
}

func (h *UserHandler) GetUsers(
	w http.ResponseWriter,
	r *http.Request,
) {
	if r.Method != http.MethodGet {
		writeJSON(w, http.StatusMethodNotAllowed, map[string]string{
			"error": "Method not allowed",
		})
		return
	}

	page := 1
	perPage := 8

	if value := r.URL.Query().Get("page"); value != "" {
		parsed, err := strconv.Atoi(value)
		if err != nil {
			writeJSON(w, http.StatusBadRequest, map[string]string{
				"error": "Invalid page parameter",
			})
			return
		}
		page = parsed
	}

	if value := r.URL.Query().Get("per_page"); value != "" {
		parsed, err := strconv.Atoi(value)
		if err != nil {
			writeJSON(w, http.StatusBadRequest, map[string]string{
				"error": "Invalid per_page parameter",
			})
			return
		}
		perPage = parsed
	}

	users, err := h.service.GetUsers(r.Context(), page, perPage)
	if err != nil {
		writeJSON(w, http.StatusBadRequest, map[string]string{
			"error": err.Error(),
		})
		return
	}

	writeJSON(w, http.StatusOK, users)
}
