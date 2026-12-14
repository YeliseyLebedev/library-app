package main

import (
	"time"

	"gorm.io/gorm"
)

type Author struct {
	gorm.Model
	FullName string `gorm:"type:varchar(100);not null"`
	Country  string `gorm:"type:varchar(50)"`
	Bio      string `gorm:"type:text"`
}

type Publisher struct {
	gorm.Model
	Name    string `gorm:"type:varchar(100);not null"`
	City    string `gorm:"type:varchar(50)"`
	Founded int    `gorm:"type:int"`
}

type Genre struct {
	gorm.Model
	Name        string `gorm:"type:varchar(50);not null;unique"`
	Description string `gorm:"type:text"`
}

type Reader struct {
	gorm.Model
	FullName string `gorm:"type:varchar(100);not null"`
	Passport string `gorm:"type:varchar(20);unique;not null"`
	Phone    string `gorm:"type:varchar(20)"`
	Email    string `gorm:"type:varchar(50);unique"`
	RegDate  time.Time
}

type Book struct {
	gorm.Model
	Title       string `gorm:"type:varchar(200);not null"`
	ISBN        string `gorm:"uniqueIndex;type:varchar(20)"`
	PublishYear int    `gorm:"type:int"`
	Pages       int    `gorm:"type:int"`

	PublisherID uint
	Publisher   Publisher `gorm:"constraint:OnUpdate:CASCADE,OnDelete:SET NULL;"`

	GenreID uint
	Genre   Genre `gorm:"constraint:OnUpdate:CASCADE,OnDelete:SET NULL;"`

	Authors []Author `gorm:"many2many:book_authors;"`
}

type BookCopy struct {
	gorm.Model
	BookID    uint
	Book      Book   `gorm:"constraint:OnUpdate:CASCADE,OnDelete:CASCADE;"`
	Condition string `gorm:"type:varchar(50)"`
	Status    string `gorm:"type:varchar(20);default:'Доступен'"`
}

type Loan struct {
	gorm.Model
	BookCopyID uint
	BookCopy   BookCopy `gorm:"constraint:OnUpdate:CASCADE,OnDelete:RESTRICT;"`
	ReaderID   uint
	Reader     Reader `gorm:"constraint:OnUpdate:CASCADE,OnDelete:CASCADE;"`

	IssueDate    time.Time
	PlanReturn   time.Time
	ActualReturn *time.Time
}

type Reservation struct {
	gorm.Model
	BookID   uint
	Book     Book `gorm:"constraint:OnUpdate:CASCADE,OnDelete:CASCADE;"`
	ReaderID uint
	Reader   Reader `gorm:"constraint:OnUpdate:CASCADE,OnDelete:CASCADE;"`

	ReservationDate time.Time
	ExpiryDate      time.Time
	Status          string `gorm:"type:varchar(20);default:'Активна'"`
}

type Fine struct {
	gorm.Model
	LoanID   uint
	Loan     Loan `gorm:"constraint:OnUpdate:CASCADE,OnDelete:CASCADE;"`
	ReaderID uint
	Reader   Reader `gorm:"constraint:OnUpdate:CASCADE,OnDelete:CASCADE;"`

	Amount    float64 `gorm:"type:decimal(10,2);not null"`
	Reason    string  `gorm:"type:varchar(100)"`
	IsPaid    bool    `gorm:"default:false"`
	IssueDate time.Time
}

type Review struct {
	gorm.Model
	BookID   uint
	Book     Book `gorm:"constraint:OnUpdate:CASCADE,OnDelete:CASCADE;"`
	ReaderID uint
	Reader   Reader `gorm:"constraint:OnUpdate:CASCADE,OnDelete:CASCADE;"`

	Rating int    `gorm:"type:int;not null;check:rating >= 1 AND rating <= 5"`
	Text   string `gorm:"type:text"`
}

type User struct {
	gorm.Model
	Username string `gorm:"unique;not null"`
	Password string `gorm:"not null"`
	Role     string `gorm:"type:varchar(20);default:'reader'"`
	ReaderID *uint
	Reader   *Reader `gorm:"foreignKey:ReaderID"`
}
