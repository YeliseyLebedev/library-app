package main

import (
	"net/http"
	"time"

	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

type RegisterHandler struct {
	DB *gorm.DB
}

func (h *RegisterHandler) ShowRegister(c *gin.Context) {
	c.HTML(http.StatusOK, "register.html", nil)
}

func (h *RegisterHandler) Register(c *gin.Context) {
	username := c.PostForm("username")
	password := c.PostForm("password")
	fullName := c.PostForm("full_name")
	passport := c.PostForm("passport")
	phone := c.PostForm("phone")
	email := c.PostForm("email")

	var existing User
	if h.DB.Where("username = ?", username).First(&existing).Error == nil {
		c.HTML(http.StatusBadRequest, "register.html", gin.H{"error": "Пользователь с таким логином уже существует"})
		return
	}

	reader := Reader{
		FullName: fullName,
		Passport: passport,
		Phone:    phone,
		Email:    email,
		RegDate:  time.Now(),
	}
	h.DB.Create(&reader)

	user := User{
		Username: username,
		Password: password,
		Role:     "reader",
		ReaderID: &reader.ID,
	}
	h.DB.Create(&user)

	c.Redirect(http.StatusFound, "/login")
}
