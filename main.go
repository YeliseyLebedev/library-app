package main

import (
	"fmt"
	"log"

	"github.com/gin-gonic/gin"
	"gorm.io/driver/postgres"
	"gorm.io/gorm"
)

func main() {
	dsn := "host=127.0.0.1 user=postgres password=1 dbname=library port=5432 sslmode=disable TimeZone=Asia/Novosibirsk"
	db, err := gorm.Open(postgres.Open(dsn), &gorm.Config{})
	if err != nil {
		log.Fatal("Ошибка подключения:", err)
	}
	fmt.Println("Успешное подключение к PostgreSQL!")

	err = db.AutoMigrate(
		&Author{}, &Publisher{}, &Genre{}, &Reader{}, &Book{},
		&BookCopy{}, &Loan{}, &Reservation{}, &Fine{}, &Review{}, &User{},
	)
	if err != nil {
		log.Fatal("Ошибка миграции:", err)
	}
	fmt.Println("Все таблицы успешно созданы!")

	SeedData(db)

	r := gin.Default()
	r.LoadHTMLGlob("templates/*")

	bookHandler := &BookHandler{DB: db}
	authHandler := &AuthHandler{DB: db}
	loanHandler := &LoanHandler{DB: db}
	exportHandler := &ExportHandler{DB: db}
	readerHandler := &ReaderHandler{DB: db}
	registerHandler := &RegisterHandler{DB: db}

	r.GET("/", bookHandler.GetBooks)
	r.GET("/login", authHandler.ShowLogin)
	r.POST("/login", authHandler.Login)
	r.GET("/logout", authHandler.Logout)

	r.GET("/register", registerHandler.ShowRegister)
	r.POST("/register", registerHandler.Register)

	r.GET("/issue", RequireRole("librarian", "admin"), loanHandler.ShowIssuePage)
	r.POST("/issue", RequireRole("librarian", "admin"), loanHandler.IssueBook)

	r.GET("/reserve", loanHandler.ShowReservePage)
	r.POST("/reserve", loanHandler.ReserveBook)

	r.GET("/export/json", exportHandler.ExportJSON)
	r.GET("/export/csv", exportHandler.ExportCSV)

	r.GET("/cabinet", RequireRole("reader", "admin", "librarian"), readerHandler.ShowCabinet)

	fmt.Println("Сервер запущен на http://localhost:8080")
	r.Run(":8080")
}
