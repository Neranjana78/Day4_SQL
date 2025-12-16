use librarymng;

CREATE DATABASE library_db;
USE library_db;

CREATE TABLE authors (
  author_id INT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  email VARCHAR(50) UNIQUE
);

CREATE TABLE members (
  member_id INT PRIMARY KEY,
  name VARCHAR(50) NOT NULL,
  phone VARCHAR(15) UNIQUE NOT NULL
);

CREATE TABLE books (
  book_id INT PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  author_id INT,
  price INT CHECK (price > 0),
  available_copies INT CHECK (available_copies >= 0),
  FOREIGN KEY (author_id) REFERENCES authors(author_id)
);

CREATE TABLE temp_table (
  temp_id INT PRIMARY KEY,
  remarks VARCHAR(50)
);


ALTER TABLE members ADD email VARCHAR(50);

DROP TABLE IF EXISTS temp_table;

INSERT INTO authors VALUES (1, 'R K Narayan', 'rkn@gmail.com');
INSERT INTO members VALUES (101, 'Arun', '9876543210', 'arun@gmail.com');
INSERT INTO books VALUES (201, 'Malgudi Days', 1, 300, 5);

UPDATE books SET price = 350 WHERE book_id = 201;

DELETE FROM members WHERE member_id = 101;

