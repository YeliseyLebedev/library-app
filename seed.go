package main

import (
	"fmt"
	"time"

	"gorm.io/gorm"
)

func SeedData(db *gorm.DB) {
	var count int64
	db.Model(&Author{}).Count(&count)
	if count > 0 {
		fmt.Println("Данные уже есть, пропускаем заполнение.")
		return
	}

	authors := []Author{
		{FullName: "Лев Толстой", Country: "Россия", Bio: "Русский писатель"},
		{FullName: "Джоан Роулинг", Country: "Великобритания", Bio: "Автор Гарри Поттера"},
		{FullName: "Роберт Мартин", Country: "США", Bio: "Автор книги Чистый код"},
	}
	db.Create(&authors)

	publishers := []Publisher{
		{Name: "Эксмо", City: "Москва", Founded: 1991},
		{Name: "АСТ", City: "Москва", Founded: 1990},
	}
	db.Create(&publishers)

	genres := []Genre{
		{Name: "Роман", Description: "Художественная проза"},
		{Name: "Фэнтези", Description: "Магия и приключения"},
		{Name: "Программирование", Description: "Техническая литература"},
	}
	db.Create(&genres)

	readers := []Reader{
		{FullName: "Иванов Иван", Passport: "4510 123456", Phone: "+7-900-111-22-33", Email: "ivanov@mail.ru", RegDate: time.Now()},
		{FullName: "Петрова Анна", Passport: "4512 654321", Phone: "+7-900-444-55-66", Email: "petrova@mail.ru", RegDate: time.Now()},
	}
	db.Create(&readers)

	books := []Book{
		{Title: "Война и мир", ISBN: "978-5-04-1160001", PublishYear: 1869, Pages: 1300, PublisherID: publishers[0].ID, GenreID: genres[0].ID, Authors: []Author{authors[0]}},
		{Title: "Гарри Поттер и философский камень", ISBN: "978-5-04-1160002", PublishYear: 1997, Pages: 400, PublisherID: publishers[1].ID, GenreID: genres[1].ID, Authors: []Author{authors[1]}},
		{Title: "Чистый код", ISBN: "978-5-04-1160003", PublishYear: 2008, Pages: 464, PublisherID: publishers[0].ID, GenreID: genres[2].ID, Authors: []Author{authors[2]}},
	}
	db.Create(&books)

	copies := []BookCopy{
		{BookID: books[0].ID, Condition: "Новая", Status: "Доступен"},
		{BookID: books[0].ID, Condition: "Хорошая", Status: "Доступен"},
		{BookID: books[1].ID, Condition: "Новая", Status: "Выдан"},
		{BookID: books[2].ID, Condition: "Новая", Status: "Доступен"},
	}
	db.Create(&copies)

	loan := Loan{
		BookCopyID: copies[2].ID,
		ReaderID:   readers[0].ID,
		IssueDate:  time.Now().AddDate(0, 0, -5),
		PlanReturn: time.Now().AddDate(0, 0, 9),
	}
	db.Create(&loan)

	res := Reservation{
		BookID:          books[2].ID,
		ReaderID:        readers[1].ID,
		ReservationDate: time.Now(),
		ExpiryDate:      time.Now().AddDate(0, 0, 3),
		Status:          "Активна",
	}
	db.Create(&res)

	fine := Fine{
		LoanID:    loan.ID,
		ReaderID:  loan.ReaderID,
		Amount:    500.00,
		Reason:    "Просрочка возврата",
		IsPaid:    false,
		IssueDate: time.Now(),
	}
	db.Create(&fine)

	review := Review{
		BookID:   books[1].ID,
		ReaderID: readers[0].ID,
		Rating:   5,
		Text:     "Отличная книга!",
	}
	db.Create(&review)

	users := []User{
		{Username: "admin", Password: "1", Role: "admin"},
		{Username: "lib", Password: "1", Role: "librarian"},
	}
	db.Create(&users)

	readerUser := User{
		Username: "reader",
		Password: "1",
		Role:     "reader",
		ReaderID: &readers[0].ID,
	}
	db.Create(&readerUser)

	fmt.Println("Тестовые данные успешно добавлены!")
}
