package main

import (
	"net/http"

	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

type ReaderHandler struct {
	DB *gorm.DB
}

func (h *ReaderHandler) ShowCabinet(c *gin.Context) {
	session, _ := store.Get(c.Request, "session")
	userID, _ := session.Values["user_id"].(uint)

	var user User
	h.DB.First(&user, userID)

	var loans []Loan
	var reservations []Reservation
	var fines []Fine

	if user.ReaderID != nil {
		h.DB.Preload("BookCopy").Preload("BookCopy.Book").Where("reader_id = ?", *user.ReaderID).Find(&loans)
		h.DB.Preload("Book").Preload("Book.Authors").Where("reader_id = ?", *user.ReaderID).Find(&reservations)
		h.DB.Where("reader_id = ?", *user.ReaderID).Find(&fines)
	}

	c.HTML(http.StatusOK, "cabinet.html", gin.H{
		"username":     user.Username,
		"loans":        loans,
		"reservations": reservations,
		"fines":        fines,
	})
}
