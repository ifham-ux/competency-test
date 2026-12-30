package repositories

import (
	"competency-backend/internal/models"
	"context"
	"encoding/json"
	"fmt"
	"net/http"
	"net/url"
	"strconv"
	"time"
)

type UserRepository struct {
	client *http.Client
	apiKey string
}

func NewUserRepository(apiKey string) *UserRepository {
	return &UserRepository{
		client: &http.Client{
			Timeout: 10 * time.Second,
		},
		apiKey: apiKey,
	}
}

func (r *UserRepository) GetUsers(
	ctx context.Context,
	page int,
	perPage int,
) (*models.UserResponse, error) {

	endpoint := "https://reqres.in/api/users"
	params := url.Values{}
	params.Set("page", strconv.Itoa(page))
	params.Set("per_page", strconv.Itoa(perPage))
	requestURL := endpoint + "?" + params.Encode()

	req, err := http.NewRequestWithContext(
		ctx,
		http.MethodGet,
		requestURL,
		nil,
	)
	if err != nil {
		return nil, fmt.Errorf("create ReqRes requests: %w", err)
	}

	req.Header.Set("x-api-key", r.apiKey)
	req.Header.Set("Accept", "application/json")

	resp, err := r.client.Do(req)
	if err != nil {
		return nil, fmt.Errorf("call ReqRes: %w", err)
	}
	defer resp.Body.Close()

	if resp.StatusCode != http.StatusOK {
		return nil, fmt.Errorf(
			"ReqRes returned HTTP status %d",
			resp.StatusCode,
		)
	}

	var result models.UserResponse

	if err := json.NewDecoder(resp.Body).Decode(&result); err != nil {
		return nil, fmt.Errorf("decode ReqRes response: %w", err)
	}
	return &result, nil
}
