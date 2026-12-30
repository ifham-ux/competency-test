package services

import (
	"competency-backend/internal/models"
	"context"
	"fmt"
)

type UserRepository interface {
	GetUsers(
		ctx context.Context,
		page int,
		perPage int,
	) (*models.UserResponse, error)
}

type UserService struct {
	repository UserRepository
}

func NewUserService(repository UserRepository) *UserService {
	return &UserService{
		repository: repository,
	}
}

func (s *UserService) GetUsers(
	ctx context.Context,
	page int,
	perPage int,
) (*models.UserResponse, error) {
	if page < 1 {
		return nil, fmt.Errorf("must be greater than 0")
	}

	if perPage < 1 || perPage > 100 {
		return nil, fmt.Errorf("must be between 1 and 100")
	}

	users, err := s.repository.GetUsers(ctx, page, perPage)
	if err != nil {
		return nil, fmt.Errorf("get users: %w", err)
	}

	return users, nil

}
