package main

import (
	"net/http"
	"strconv"
	"time"

	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

type LoanHandler struct {
	DB *gorm.DB
}

func (h *LoanHandler) ShowIssuePage(c *gin.Context) {
	var readers []Reader
	var copies []BookCopy
	h.DB.Find(&readers)
	h.DB.Preload("Book").Where("status = ?", "Доступен").Find(&copies)

	c.HTML(http.StatusOK, "issue.html", gin.H{
		"readers": readers,
		"copies":  copies,
	})
}

func (h *LoanHandler) IssueBook(c *gin.Context) {
	readerID := c.PostForm("reader_id")
	copyID := c.PostForm("copy_id")

	now := time.Now()
	planReturn := now.AddDate(0, 0, 14)

	loan := Loan{
		BookCopyID: parseUint(copyID),
		ReaderID:   parseUint(readerID),
		IssueDate:  now,
		PlanReturn: planReturn,
	}
	h.DB.Create(&loan)

	h.DB.Model(&BookCopy{}).Where("id = ?", copyID).Update("status", "Выдан")

	c.Redirect(http.StatusFound, "/issue")
}

func (h *LoanHandler) ShowReservePage(c *gin.Context) {
	session, _ := store.Get(c.Request, "session")
	role, _ := session.Values["role"].(string)
	userID, _ := session.Values["user_id"].(uint)

	var books []Book
	h.DB.Preload("Authors").Find(&books)

	var readers []Reader
	if role == "reader" {
		var user User
		h.DB.First(&user, userID)
		if user.ReaderID != nil {
			h.DB.Where("id = ?", *user.ReaderID).Find(&readers)
		}
	} else {
		h.DB.Find(&readers)
	}

	c.HTML(http.StatusOK, "reserve.html", gin.H{
		"books":    books,
		"readers":  readers,
		"isReader": role == "reader",
	})
}

func (h *LoanHandler) ReserveBook(c *gin.Context) {
	session, _ := store.Get(c.Request, "session")
	role, _ := session.Values["role"].(string)
	userID, _ := session.Values["user_id"].(uint)

	var readerID string
	if role == "reader" {
		var user User
		h.DB.First(&user, userID)
		if user.ReaderID != nil {
			readerID = strconv.FormatUint(uint64(*user.ReaderID), 10)
		}
	} else {
		readerID = c.PostForm("reader_id")
	}

	bookID := c.PostForm("book_id")

	now := time.Now()
	res := Reservation{
		BookID:          parseUint(bookID),
		ReaderID:        parseUint(readerID),
		ReservationDate: now,
		ExpiryDate:      now.AddDate(0, 0, 3),
		Status:          "Активна",
	}
	h.DB.Create(&res)

	c.Redirect(http.StatusFound, "/cabinet")
}

func parseUint(s string) uint {
	var n uint
	for _, ch := range s {
		if ch >= '0' && ch <= '9' {
			n = n*10 + uint(ch-'0')
		}
	}
	return n
}
