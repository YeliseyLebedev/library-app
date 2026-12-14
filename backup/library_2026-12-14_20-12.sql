--
-- PostgreSQL database dump
--

\restrict nXOiFGa9ks9iW9U6DwwWnSSaZulEjqZPlo4cM0fXTB2Gz4wVlbsU7Wbu5LXqJ1l

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: authors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.authors (
    id bigint NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    full_name character varying(100) NOT NULL,
    country character varying(50),
    bio text
);


ALTER TABLE public.authors OWNER TO postgres;

--
-- Name: authors_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.authors_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.authors_id_seq OWNER TO postgres;

--
-- Name: authors_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.authors_id_seq OWNED BY public.authors.id;


--
-- Name: book_authors; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.book_authors (
    book_id bigint NOT NULL,
    author_id bigint NOT NULL
);


ALTER TABLE public.book_authors OWNER TO postgres;

--
-- Name: book_copies; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.book_copies (
    id bigint NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    book_id bigint,
    condition character varying(50),
    status character varying(20) DEFAULT 'Доступен'::character varying
);


ALTER TABLE public.book_copies OWNER TO postgres;

--
-- Name: book_copies_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.book_copies_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.book_copies_id_seq OWNER TO postgres;

--
-- Name: book_copies_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.book_copies_id_seq OWNED BY public.book_copies.id;


--
-- Name: books; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.books (
    id bigint NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    title character varying(200) NOT NULL,
    isbn character varying(20),
    publish_year bigint,
    pages bigint,
    publisher_id bigint,
    genre_id bigint
);


ALTER TABLE public.books OWNER TO postgres;

--
-- Name: books_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.books_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.books_id_seq OWNER TO postgres;

--
-- Name: books_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.books_id_seq OWNED BY public.books.id;


--
-- Name: fines; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.fines (
    id bigint NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    loan_id bigint,
    reader_id bigint,
    amount numeric(10,2) NOT NULL,
    reason character varying(100),
    is_paid boolean DEFAULT false,
    issue_date timestamp with time zone
);


ALTER TABLE public.fines OWNER TO postgres;

--
-- Name: fines_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.fines_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.fines_id_seq OWNER TO postgres;

--
-- Name: fines_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.fines_id_seq OWNED BY public.fines.id;


--
-- Name: genres; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genres (
    id bigint NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    name character varying(50) NOT NULL,
    description text
);


ALTER TABLE public.genres OWNER TO postgres;

--
-- Name: genres_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.genres_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.genres_id_seq OWNER TO postgres;

--
-- Name: genres_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.genres_id_seq OWNED BY public.genres.id;


--
-- Name: loans; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.loans (
    id bigint NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    book_copy_id bigint,
    reader_id bigint,
    issue_date timestamp with time zone,
    plan_return timestamp with time zone,
    actual_return timestamp with time zone
);


ALTER TABLE public.loans OWNER TO postgres;

--
-- Name: loans_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.loans_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.loans_id_seq OWNER TO postgres;

--
-- Name: loans_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.loans_id_seq OWNED BY public.loans.id;


--
-- Name: publishers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.publishers (
    id bigint NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    name character varying(100) NOT NULL,
    city character varying(50),
    founded bigint
);


ALTER TABLE public.publishers OWNER TO postgres;

--
-- Name: publishers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.publishers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.publishers_id_seq OWNER TO postgres;

--
-- Name: publishers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.publishers_id_seq OWNED BY public.publishers.id;


--
-- Name: readers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.readers (
    id bigint NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    full_name character varying(100) NOT NULL,
    passport character varying(20) NOT NULL,
    phone character varying(20),
    email character varying(50),
    reg_date timestamp with time zone
);


ALTER TABLE public.readers OWNER TO postgres;

--
-- Name: readers_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.readers_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.readers_id_seq OWNER TO postgres;

--
-- Name: readers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.readers_id_seq OWNED BY public.readers.id;


--
-- Name: reservations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reservations (
    id bigint NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    book_id bigint,
    reader_id bigint,
    reservation_date timestamp with time zone,
    expiry_date timestamp with time zone,
    status character varying(20) DEFAULT 'Активна'::character varying
);


ALTER TABLE public.reservations OWNER TO postgres;

--
-- Name: reservations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reservations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reservations_id_seq OWNER TO postgres;

--
-- Name: reservations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reservations_id_seq OWNED BY public.reservations.id;


--
-- Name: reviews; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.reviews (
    id bigint NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    book_id bigint,
    reader_id bigint,
    rating bigint NOT NULL,
    text text,
    CONSTRAINT chk_reviews_rating CHECK (((rating >= 1) AND (rating <= 5)))
);


ALTER TABLE public.reviews OWNER TO postgres;

--
-- Name: reviews_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.reviews_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.reviews_id_seq OWNER TO postgres;

--
-- Name: reviews_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.reviews_id_seq OWNED BY public.reviews.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    created_at timestamp with time zone,
    updated_at timestamp with time zone,
    deleted_at timestamp with time zone,
    username text NOT NULL,
    password text NOT NULL,
    role character varying(20) DEFAULT 'reader'::character varying,
    reader_id bigint
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: authors id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors ALTER COLUMN id SET DEFAULT nextval('public.authors_id_seq'::regclass);


--
-- Name: book_copies id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_copies ALTER COLUMN id SET DEFAULT nextval('public.book_copies_id_seq'::regclass);


--
-- Name: books id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books ALTER COLUMN id SET DEFAULT nextval('public.books_id_seq'::regclass);


--
-- Name: fines id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fines ALTER COLUMN id SET DEFAULT nextval('public.fines_id_seq'::regclass);


--
-- Name: genres id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres ALTER COLUMN id SET DEFAULT nextval('public.genres_id_seq'::regclass);


--
-- Name: loans id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loans ALTER COLUMN id SET DEFAULT nextval('public.loans_id_seq'::regclass);


--
-- Name: publishers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publishers ALTER COLUMN id SET DEFAULT nextval('public.publishers_id_seq'::regclass);


--
-- Name: readers id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.readers ALTER COLUMN id SET DEFAULT nextval('public.readers_id_seq'::regclass);


--
-- Name: reservations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reservations ALTER COLUMN id SET DEFAULT nextval('public.reservations_id_seq'::regclass);


--
-- Name: reviews id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews ALTER COLUMN id SET DEFAULT nextval('public.reviews_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.authors (id, created_at, updated_at, deleted_at, full_name, country, bio) FROM stdin;
1	2026-12-11 19:56:32.889071+03	2026-12-11 19:56:32.889071+03	\N	Лев Толстой	Россия	Русский писатель
2	2026-12-11 19:56:32.889071+03	2026-12-11 19:56:32.889071+03	\N	Джоан Роулинг	Великобритания	Автор Гарри Поттера
3	2026-12-11 19:56:32.889071+03	2026-12-11 19:56:32.889071+03	\N	Роберт Мартин	США	Автор книги Чистый код
4	2026-12-14 19:25:49.565381+03	2026-12-14 19:25:49.565381+03	\N	Лев Толстой	Россия	Русский писатель
5	2026-12-14 19:25:49.565381+03	2026-12-14 19:25:49.565381+03	\N	Джоан Роулинг	Великобритания	Автор Гарри Поттера
6	2026-12-14 19:25:49.565381+03	2026-12-14 19:25:49.565381+03	\N	Роберт Мартин	США	Автор книги Чистый код
7	2026-12-14 19:29:42.982227+03	2026-12-14 19:29:42.982227+03	\N	Лев Толстой	Россия	Русский писатель
8	2026-12-14 19:29:42.982227+03	2026-12-14 19:29:42.982227+03	\N	Джоан Роулинг	Великобритания	Автор Гарри Поттера
9	2026-12-14 19:29:42.982227+03	2026-12-14 19:29:42.982227+03	\N	Роберт Мартин	США	Автор книги Чистый код
10	2026-12-14 19:31:53.166422+03	2026-12-14 19:31:53.166422+03	\N	Лев Толстой	Россия	Русский писатель
11	2026-12-14 19:31:53.166422+03	2026-12-14 19:31:53.166422+03	\N	Джоан Роулинг	Великобритания	Автор Гарри Поттера
12	2026-12-14 19:31:53.166422+03	2026-12-14 19:31:53.166422+03	\N	Роберт Мартин	США	Автор книги Чистый код
13	2026-12-14 19:32:19.349007+03	2026-12-14 19:32:19.349007+03	\N	Лев Толстой	Россия	Русский писатель
14	2026-12-14 19:32:19.349007+03	2026-12-14 19:32:19.349007+03	\N	Джоан Роулинг	Великобритания	Автор Гарри Поттера
15	2026-12-14 19:32:19.349007+03	2026-12-14 19:32:19.349007+03	\N	Роберт Мартин	США	Автор книги Чистый код
\.


--
-- Data for Name: book_authors; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.book_authors (book_id, author_id) FROM stdin;
1	1
2	2
3	3
\.


--
-- Data for Name: book_copies; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.book_copies (id, created_at, updated_at, deleted_at, book_id, condition, status) FROM stdin;
2	2026-12-11 19:56:32.901174+03	2026-12-11 19:56:32.901174+03	\N	1	Хорошая	Доступен
3	2026-12-11 19:56:32.901174+03	2026-12-11 19:56:32.901174+03	\N	2	Новая	Выдан
4	2026-12-11 19:56:32.901174+03	2026-12-11 19:56:32.901174+03	\N	3	Новая	Доступен
1	2026-12-11 19:56:32.901174+03	2026-12-14 19:41:49.456165+03	\N	1	Новая	Выдан
\.


--
-- Data for Name: books; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.books (id, created_at, updated_at, deleted_at, title, isbn, publish_year, pages, publisher_id, genre_id) FROM stdin;
1	2026-12-11 19:56:32.896903+03	2026-12-11 19:56:32.896903+03	\N	Война и мир	978-5-04-1160001	1869	1300	1	1
2	2026-12-11 19:56:32.896903+03	2026-12-11 19:56:32.896903+03	\N	Гарри Поттер и философский камень	978-5-04-1160002	1997	400	2	2
3	2026-12-11 19:56:32.896903+03	2026-12-11 19:56:32.896903+03	\N	Чистый код	978-5-04-1160003	2008	464	1	3
\.


--
-- Data for Name: fines; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.fines (id, created_at, updated_at, deleted_at, loan_id, reader_id, amount, reason, is_paid, issue_date) FROM stdin;
1	2026-12-11 19:56:32.926346+03	2026-12-11 19:56:32.926346+03	\N	1	1	500.00	Просрочка возврата	f	2026-12-11 19:56:32.926346+03
\.


--
-- Data for Name: genres; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.genres (id, created_at, updated_at, deleted_at, name, description) FROM stdin;
1	2026-12-11 19:56:32.892753+03	2026-12-11 19:56:32.892753+03	\N	Роман	Художественная проза
2	2026-12-11 19:56:32.892753+03	2026-12-11 19:56:32.892753+03	\N	Фэнтези	Магия и приключения
3	2026-12-11 19:56:32.892753+03	2026-12-11 19:56:32.892753+03	\N	Программирование	Техническая литература
\.


--
-- Data for Name: loans; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.loans (id, created_at, updated_at, deleted_at, book_copy_id, reader_id, issue_date, plan_return, actual_return) FROM stdin;
1	2026-12-11 19:56:32.923888+03	2026-12-11 19:56:32.923888+03	\N	3	1	2026-12-06 19:56:32.90308+03	2026-12-20 19:56:32.923364+03	\N
6	2026-12-14 19:41:49.452435+03	2026-12-14 19:41:49.452435+03	\N	1	1	2026-12-14 19:41:49.451913+03	2026-12-28 19:41:49.451913+03	\N
\.


--
-- Data for Name: publishers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.publishers (id, created_at, updated_at, deleted_at, name, city, founded) FROM stdin;
1	2026-12-11 19:56:32.891433+03	2026-12-11 19:56:32.891433+03	\N	Эксмо	Москва	1991
2	2026-12-11 19:56:32.891433+03	2026-12-11 19:56:32.891433+03	\N	АСТ	Москва	1990
3	2026-12-14 19:25:49.567716+03	2026-12-14 19:25:49.567716+03	\N	Эксмо	Москва	1991
4	2026-12-14 19:25:49.567716+03	2026-12-14 19:25:49.567716+03	\N	АСТ	Москва	1990
5	2026-12-14 19:29:42.983764+03	2026-12-14 19:29:42.983764+03	\N	Эксмо	Москва	1991
6	2026-12-14 19:29:42.983764+03	2026-12-14 19:29:42.983764+03	\N	АСТ	Москва	1990
7	2026-12-14 19:31:53.196836+03	2026-12-14 19:31:53.196836+03	\N	Эксмо	Москва	1991
8	2026-12-14 19:31:53.196836+03	2026-12-14 19:31:53.196836+03	\N	АСТ	Москва	1990
9	2026-12-14 19:32:19.353295+03	2026-12-14 19:32:19.353295+03	\N	Эксмо	Москва	1991
10	2026-12-14 19:32:19.353295+03	2026-12-14 19:32:19.353295+03	\N	АСТ	Москва	1990
\.


--
-- Data for Name: readers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.readers (id, created_at, updated_at, deleted_at, full_name, passport, phone, email, reg_date) FROM stdin;
1	2026-12-11 19:56:32.894851+03	2026-12-11 19:56:32.894851+03	\N	Иванов Иван	4510 123456	+7-900-111-22-33	ivanov@mail.ru	2026-12-11 19:56:32.894345+03
2	2026-12-11 19:56:32.894851+03	2026-12-11 19:56:32.894851+03	\N	Петрова Анна	4512 654321	+7-900-444-55-66	petrova@mail.ru	2026-12-11 19:56:32.894345+03
\.


--
-- Data for Name: reservations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reservations (id, created_at, updated_at, deleted_at, book_id, reader_id, reservation_date, expiry_date, status) FROM stdin;
1	2026-12-11 19:56:32.925156+03	2026-12-11 19:56:32.925156+03	\N	3	2	2026-12-11 19:56:32.925156+03	2026-12-14 19:56:32.925156+03	Активна
6	2026-12-14 19:42:24.971548+03	2026-12-14 19:42:24.971548+03	\N	2	1	2026-12-14 19:42:24.9709+03	2026-12-17 19:42:24.9709+03	Активна
\.


--
-- Data for Name: reviews; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.reviews (id, created_at, updated_at, deleted_at, book_id, reader_id, rating, text) FROM stdin;
1	2026-12-11 19:56:32.927615+03	2026-12-11 19:56:32.927615+03	\N	2	1	5	Отличная книга!
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, created_at, updated_at, deleted_at, username, password, role, reader_id) FROM stdin;
4	2026-12-14 19:31:53.248827+03	2026-12-14 19:31:53.248827+03	\N	admin	1	admin	\N
5	2026-12-14 19:31:53.248827+03	2026-12-14 19:31:53.248827+03	\N	lib	1	librarian	\N
9	2026-12-14 19:34:54.576952+03	2026-12-14 19:34:54.576952+03	\N	reader	1	reader	1
\.


--
-- Name: authors_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.authors_id_seq', 15, true);


--
-- Name: book_copies_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.book_copies_id_seq', 20, true);


--
-- Name: books_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.books_id_seq', 7, true);


--
-- Name: fines_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.fines_id_seq', 5, true);


--
-- Name: genres_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.genres_id_seq', 7, true);


--
-- Name: loans_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.loans_id_seq', 6, true);


--
-- Name: publishers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.publishers_id_seq', 10, true);


--
-- Name: readers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.readers_id_seq', 6, true);


--
-- Name: reservations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reservations_id_seq', 6, true);


--
-- Name: reviews_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.reviews_id_seq', 5, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 9, true);


--
-- Name: authors authors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.authors
    ADD CONSTRAINT authors_pkey PRIMARY KEY (id);


--
-- Name: book_authors book_authors_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_authors
    ADD CONSTRAINT book_authors_pkey PRIMARY KEY (book_id, author_id);


--
-- Name: book_copies book_copies_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_copies
    ADD CONSTRAINT book_copies_pkey PRIMARY KEY (id);


--
-- Name: books books_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pkey PRIMARY KEY (id);


--
-- Name: fines fines_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fines
    ADD CONSTRAINT fines_pkey PRIMARY KEY (id);


--
-- Name: genres genres_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT genres_pkey PRIMARY KEY (id);


--
-- Name: loans loans_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loans
    ADD CONSTRAINT loans_pkey PRIMARY KEY (id);


--
-- Name: publishers publishers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.publishers
    ADD CONSTRAINT publishers_pkey PRIMARY KEY (id);


--
-- Name: readers readers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.readers
    ADD CONSTRAINT readers_pkey PRIMARY KEY (id);


--
-- Name: reservations reservations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reservations
    ADD CONSTRAINT reservations_pkey PRIMARY KEY (id);


--
-- Name: reviews reviews_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT reviews_pkey PRIMARY KEY (id);


--
-- Name: genres uni_genres_name; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genres
    ADD CONSTRAINT uni_genres_name UNIQUE (name);


--
-- Name: readers uni_readers_email; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.readers
    ADD CONSTRAINT uni_readers_email UNIQUE (email);


--
-- Name: readers uni_readers_passport; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.readers
    ADD CONSTRAINT uni_readers_passport UNIQUE (passport);


--
-- Name: users uni_users_username; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT uni_users_username UNIQUE (username);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: idx_authors_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_authors_deleted_at ON public.authors USING btree (deleted_at);


--
-- Name: idx_book_copies_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_book_copies_deleted_at ON public.book_copies USING btree (deleted_at);


--
-- Name: idx_books_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_books_deleted_at ON public.books USING btree (deleted_at);


--
-- Name: idx_books_isbn; Type: INDEX; Schema: public; Owner: postgres
--

CREATE UNIQUE INDEX idx_books_isbn ON public.books USING btree (isbn);


--
-- Name: idx_fines_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_fines_deleted_at ON public.fines USING btree (deleted_at);


--
-- Name: idx_genres_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_genres_deleted_at ON public.genres USING btree (deleted_at);


--
-- Name: idx_loans_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_loans_deleted_at ON public.loans USING btree (deleted_at);


--
-- Name: idx_publishers_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_publishers_deleted_at ON public.publishers USING btree (deleted_at);


--
-- Name: idx_readers_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_readers_deleted_at ON public.readers USING btree (deleted_at);


--
-- Name: idx_reservations_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reservations_deleted_at ON public.reservations USING btree (deleted_at);


--
-- Name: idx_reviews_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_reviews_deleted_at ON public.reviews USING btree (deleted_at);


--
-- Name: idx_users_deleted_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_deleted_at ON public.users USING btree (deleted_at);


--
-- Name: book_authors fk_book_authors_author; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_authors
    ADD CONSTRAINT fk_book_authors_author FOREIGN KEY (author_id) REFERENCES public.authors(id);


--
-- Name: book_authors fk_book_authors_book; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_authors
    ADD CONSTRAINT fk_book_authors_book FOREIGN KEY (book_id) REFERENCES public.books(id);


--
-- Name: book_copies fk_book_copies_book; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.book_copies
    ADD CONSTRAINT fk_book_copies_book FOREIGN KEY (book_id) REFERENCES public.books(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: books fk_books_genre; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT fk_books_genre FOREIGN KEY (genre_id) REFERENCES public.genres(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: books fk_books_publisher; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT fk_books_publisher FOREIGN KEY (publisher_id) REFERENCES public.publishers(id) ON UPDATE CASCADE ON DELETE SET NULL;


--
-- Name: fines fk_fines_loan; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fines
    ADD CONSTRAINT fk_fines_loan FOREIGN KEY (loan_id) REFERENCES public.loans(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: fines fk_fines_reader; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.fines
    ADD CONSTRAINT fk_fines_reader FOREIGN KEY (reader_id) REFERENCES public.readers(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: loans fk_loans_book_copy; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loans
    ADD CONSTRAINT fk_loans_book_copy FOREIGN KEY (book_copy_id) REFERENCES public.book_copies(id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- Name: loans fk_loans_reader; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.loans
    ADD CONSTRAINT fk_loans_reader FOREIGN KEY (reader_id) REFERENCES public.readers(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reservations fk_reservations_book; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reservations
    ADD CONSTRAINT fk_reservations_book FOREIGN KEY (book_id) REFERENCES public.books(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reservations fk_reservations_reader; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reservations
    ADD CONSTRAINT fk_reservations_reader FOREIGN KEY (reader_id) REFERENCES public.readers(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reviews fk_reviews_book; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT fk_reviews_book FOREIGN KEY (book_id) REFERENCES public.books(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: reviews fk_reviews_reader; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.reviews
    ADD CONSTRAINT fk_reviews_reader FOREIGN KEY (reader_id) REFERENCES public.readers(id) ON UPDATE CASCADE ON DELETE CASCADE;


--
-- Name: users fk_users_reader; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT fk_users_reader FOREIGN KEY (reader_id) REFERENCES public.readers(id);


--
-- PostgreSQL database dump complete
--

\unrestrict nXOiFGa9ks9iW9U6DwwWnSSaZulEjqZPlo4cM0fXTB2Gz4wVlbsU7Wbu5LXqJ1l

