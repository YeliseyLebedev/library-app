package main

import (
	"net/http"

	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

type BookHandler struct {
	DB *gorm.DB
}

func (h *BookHandler) GetBooks(c *gin.Context) {
	session, _ := store.Get(c.Request, "session")
	username, _ := session.Values["username"].(string)
	role, _ := session.Values["role"].(string)

	var books []Book
	h.DB.Preload("Authors").Preload("Genre").Preload("Publisher").Find(&books)

	c.HTML(http.StatusOK, "books.html", gin.H{
		"books":    books,
		"username": username,
		"role":     role,
	})
}
