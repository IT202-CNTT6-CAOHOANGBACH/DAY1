CREATE DATABASE BOOK_WORM;
USE BOOK_WORM;

CREATE TABLE authors (
	id INT PRIMARY KEY AUTO_INCREMENT, 
    full_name VARCHAR(100) NOT NULL, 
    birth_year INT NOT NULL, 
    nationality VARCHAR(50) DEFAULT 'VIET NAM'
);

CREATE TABLE books (
	 id INT PRIMARY KEY AUTO_INCREMENT, 
     book_name VARCHAR(100) NOT NULL, 
     category VARCHAR(50) NOT NULL, 
     author_id INT NOT NULL, 
     price DECIMAL(18,2) CHECK(price >= 0) DEFAULT 0, 
     publish_year INT,
     CONSTRAINT FK_book_author FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
	id INT PRIMARY KEY AUTO_INCREMENT, 
    full_name VARCHAR(100) NOT NULL, 
    email VARCHAR(100) NOT NULL UNIQUE, 
    phone VARCHAR(20) NOT NULL UNIQUE, 
    registration_date DATE DEFAULT (CURRENT_DATE)
);