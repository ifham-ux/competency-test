package handlers

import (
	"io"
	"net/http"
	"regexp"
	"time"
)

var validAvatar = regexp.MustCompile(`^[0-9]+-image\.jpg$`)

var imageClient = &http.Client{
	Timeout: 10 * time.Second,
}

func GetAvatar(w http.ResponseWriter, r *http.Request) {

	if r.Method != http.MethodGet {
		http.Error(w, "Method not allowed", http.StatusMethodNotAllowed)
		return
	}

	filename := r.PathValue("filename")

	if !validAvatar.MatchString(filename) {
		http.Error(w, "Invalid image filename", http.StatusBadRequest)
		return
	}

	imageURL := "https://reqres.in/img/faces/" + filename

	response, err := imageClient.Get(imageURL)
	if err != nil {
		http.Error(w, "Failed to retrieve image", http.StatusBadGateway)
		return
	}
	defer response.Body.Close()

	if response.StatusCode != http.StatusOK {
		http.Error(w, "Image not found", http.StatusBadGateway)
		return
	}

	contentType := response.Header.Get("Content-Type")

	if contentType != "image/jpeg" &&
		contentType != "image/png" &&
		contentType != "image/webp" {
		http.Error(w, "Invalid image type", http.StatusBadGateway)
		return
	}

	w.Header().Set("Content-Type", contentType)
	w.Header().Set("Cache-Control", "public, max-age=86400, immutable")

	_, err = io.Copy(w, io.LimitReader(response.Body, 5*1024*1024))

	if err != nil {
		return
	}
}
