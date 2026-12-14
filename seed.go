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
		{FullName: "Фёдор Достоевский", Country: "Россия", Bio: "Русский классик"},
		{FullName: "Джордж Оруэлл", Country: "Великобритания", Bio: "Автор романа 1984"},
		{FullName: "Михаил Булгаков", Country: "Россия", Bio: "Автор Мастера и Маргариты"},
		{FullName: "Дж. Р. Р. Толкин", Country: "Великобритания", Bio: "Автор Властелина колец"},
		{FullName: "Артур Конан Дойл", Country: "Великобритания", Bio: "Создатель Шерлока Холмса"},
	}
	db.Create(&authors)

	publishers := []Publisher{
		{Name: "Эксмо", City: "Москва", Founded: 1991},
		{Name: "АСТ", City: "Москва", Founded: 1990},
		{Name: "Азбука", City: "Санкт-Петербург", Founded: 1985},
		{Name: "Питер", City: "Санкт-Петербург", Founded: 1995},
	}
	db.Create(&publishers)

	genres := []Genre{
		{Name: "Роман", Description: "Художественная проза"},
		{Name: "Фэнтези", Description: "Магия и приключения"},
		{Name: "Программирование", Description: "Техническая литература"},
		{Name: "Классика", Description: "Классическая литература"},
		{Name: "Детектив", Description: "Расследования"},
		{Name: "Антиутопия", Description: "Фантастика о будущем"},
	}
	db.Create(&genres)

	readers := []Reader{
		{FullName: "Алексей Смирнов", Passport: "4510 123456", Phone: "+7-900-111-22-33", Email: "smirnov@mail.ru", RegDate: time.Now()},
		{FullName: "Мария Кузнецова", Passport: "4512 654321", Phone: "+7-900-444-55-66", Email: "kuznetsova@mail.ru", RegDate: time.Now()},
		{FullName: "Дмитрий Попов", Passport: "4515 789123", Phone: "+7-900-555-66-77", Email: "popov@mail.ru", RegDate: time.Now()},
		{FullName: "Ольга Васильева", Passport: "4518 321654", Phone: "+7-900-666-77-88", Email: "vasilieva@mail.ru", RegDate: time.Now()},
		{FullName: "Игорь Лебедев", Passport: "4520 111222", Phone: "+7-900-777-88-99", Email: "lebedev@mail.ru", RegDate: time.Now()},
	}
	db.Create(&readers)

	books := []Book{
		{Title: "Война и мир", ISBN: "978-5-04-1160001", PublishYear: 1869, Pages: 1300, PublisherID: publishers[0].ID, GenreID: genres[3].ID, Authors: []Author{authors[0]}},
		{Title: "Гарри Поттер и философский камень", ISBN: "978-5-04-1160002", PublishYear: 1997, Pages: 400, PublisherID: publishers[1].ID, GenreID: genres[1].ID, Authors: []Author{authors[1]}},
		{Title: "Чистый код", ISBN: "978-5-04-1160003", PublishYear: 2008, Pages: 464, PublisherID: publishers[0].ID, GenreID: genres[2].ID, Authors: []Author{authors[2]}},
		{Title: "Преступление и наказание", ISBN: "978-5-04-1160004", PublishYear: 1866, Pages: 671, PublisherID: publishers[2].ID, GenreID: genres[3].ID, Authors: []Author{authors[3]}},
		{Title: "1984", ISBN: "978-5-04-1160005", PublishYear: 1949, Pages: 328, PublisherID: publishers[1].ID, GenreID: genres[5].ID, Authors: []Author{authors[4]}},
		{Title: "Мастер и Маргарита", ISBN: "978-5-04-1160006", PublishYear: 1967, Pages: 480, PublisherID: publishers[2].ID, GenreID: genres[0].ID, Authors: []Author{authors[5]}},
		{Title: "Властелин колец", ISBN: "978-5-04-1160007", PublishYear: 1954, Pages: 1178, PublisherID: publishers[3].ID, GenreID: genres[1].ID, Authors: []Author{authors[6]}},
		{Title: "Приключения Шерлока Холмса", ISBN: "978-5-04-1160008", PublishYear: 1892, Pages: 307, PublisherID: publishers[2].ID, GenreID: genres[4].ID, Authors: []Author{authors[7]}},
	}
	db.Create(&books)

	copies := []BookCopy{
		{BookID: books[0].ID, Condition: "Новая", Status: "Доступен"},
		{BookID: books[0].ID, Condition: "Хорошая", Status: "Доступен"},
		{BookID: books[1].ID, Condition: "Новая", Status: "Выдан"},
		{BookID: books[2].ID, Condition: "Новая", Status: "Доступен"},
		{BookID: books[3].ID, Condition: "Хорошая", Status: "Доступен"},
		{BookID: books[4].ID, Condition: "Новая", Status: "Доступен"},
		{BookID: books[5].ID, Condition: "Новая", Status: "Доступен"},
		{BookID: books[6].ID, Condition: "Хорошая", Status: "Доступен"},
		{BookID: books[7].ID, Condition: "Новая", Status: "Доступен"},
	}
	db.Create(&copies)

	loans := []Loan{
		{BookCopyID: copies[2].ID, ReaderID: readers[0].ID, IssueDate: time.Now().AddDate(0, 0, -5), PlanReturn: time.Now().AddDate(0, 0, 9)},
		{BookCopyID: copies[3].ID, ReaderID: readers[1].ID, IssueDate: time.Now().AddDate(0, 0, -10), PlanReturn: time.Now().AddDate(0, 0, 4)},
	}
	db.Create(&loans)

	reservations := []Reservation{
		{BookID: books[2].ID, ReaderID: readers[1].ID, ReservationDate: time.Now(), ExpiryDate: time.Now().AddDate(0, 0, 3), Status: "Активна"},
		{BookID: books[5].ID, ReaderID: readers[2].ID, ReservationDate: time.Now(), ExpiryDate: time.Now().AddDate(0, 0, 3), Status: "Активна"},
	}
	db.Create(&reservations)

	fines := []Fine{
		{LoanID: loans[0].ID, ReaderID: loans[0].ReaderID, Amount: 500.00, Reason: "Просрочка возврата", IsPaid: false, IssueDate: time.Now()},
	}
	db.Create(&fines)

	reviews := []Review{
		{BookID: books[1].ID, ReaderID: readers[0].ID, Rating: 5, Text: "Отличная книга!"},
		{BookID: books[0].ID, ReaderID: readers[1].ID, Rating: 4, Text: "Классика, но долго читается."},
		{BookID: books[2].ID, ReaderID: readers[2].ID, Rating: 5, Text: "Обязательна к прочтению каждому разработчику."},
	}
	db.Create(&reviews)

	users := []User{
		{Username: "admin", Password: "1", Role: "admin"},
		{Username: "lib", Password: "1", Role: "librarian"},
	}
	db.Create(&users)

	for i := range readers {
		user := User{
			Username: fmt.Sprintf("reader%d", i+1),
			Password: "1",
			Role:     "reader",
			ReaderID: &readers[i].ID,
		}
		db.Create(&user)
	}

	fmt.Println("Тестовые данные успешно добавлены!")
}
