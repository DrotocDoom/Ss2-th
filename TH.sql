CREATE DATABASE library_db;
CREATE SCHEMA library;

CREATE TABLE library.members (
    member_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    birth_date DATE NOT NULL,
    address VARCHAR(255) NOT NULL,
    status VARCHAR(20) NOT NULL CHECK (status IN ('active', 'inactive')),
    membership_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE library.categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

CREATE TABLE library.authors(
    author_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    biography TEXT
);

CREATE TABLE library.books (
    book_id SERIAL PRIMARY KEY,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    title VARCHAR(255) NOT NULL,
    author_id INT NOT NULL,
    category_id INT NOT NULL,
    published_date DATE NOT NULL,
    publisher VARCHAR(255) NOT NULL,
    total_copies INT NOT NULL CHECK (total_copies >= 0),
    available_copies INT NOT NULL CHECK (available_copies >= 0),
    FOREIGN KEY (author_id) REFERENCES library.authors(author_id),
    FOREIGN KEY (category_id) REFERENCES library.categories(category_id)
);

CREATE TABLE library.loans (
    loan_id SERIAL PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    loan_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    return_date TIMESTAMP,
    actual_return_date TIMESTAMP,
    status VARCHAR(20) NOT NULL CHECK (status IN ('loaned', 'returned', 'overdue')),
    FOREIGN KEY (member_id) REFERENCES library.members(member_id),
    FOREIGN KEY (book_id) REFERENCES library.books(book_id)
);