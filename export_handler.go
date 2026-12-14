package main

import (
	"encoding/csv"
	"encoding/json"
	"strconv"

	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

type ExportHandler struct {
	DB *gorm.DB
}

func (h *ExportHandler) ExportJSON(c *gin.Context) {
	var books []Book
	h.DB.Preload("Authors").Preload("Genre").Preload("Publisher").Find(&books)

	c.Header("Content-Type", "application/json")
	c.Header("Content-Disposition", "attachment; filename=books.json")
	json.NewEncoder(c.Writer).Encode(books)
}

func (h *ExportHandler) ExportCSV(c *gin.Context) {
	var books []Book
	h.DB.Preload("Authors").Preload("Genre").Preload("Publisher").Find(&books)

	c.Header("Content-Type", "text/csv; charset=utf-8")
	c.Header("Content-Disposition", "attachment; filename=books.csv")

	writer := csv.NewWriter(c.Writer)
	writer.Write([]string{"ID", "Название", "ISBN", "Год", "Жанр", "Издательство", "Авторы"})

	for _, b := range books {
		var authors string
		for i, a := range b.Authors {
			if i > 0 {
				authors += ", "
			}
			authors += a.FullName
		}
		writer.Write([]string{
			strconv.FormatUint(uint64(b.ID), 10),
			b.Title,
			b.ISBN,
			strconv.Itoa(b.PublishYear),
			b.Genre.Name,
			b.Publisher.Name,
			authors,
		})
	}
	writer.Flush()
}
