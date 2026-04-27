CREATE DATABASE baitap02;
USE baitap02;

CREATE TABLE authors (
    authors_id INT AUTO_INCREMENT PRIMARY KEY,
    authors_fullname VARCHAR(250) NOT NULL,
    authors_birthyear VARCHAR(100) NOT NULL,
    authors_price DECIMAL(10,2) NOT NULL,
    authors_publishyear DATE
);

CREATE TABLE books (
    books_id INT AUTO_INCREMENT PRIMARY KEY,
    books_name VARCHAR(250) NOT NULL,
    books_category VARCHAR(1000) DEFAULT '0',
    books_price VARCHAR(250) NOT NULL,
    books_publishyear DATE,
    authors_id INT,
    FOREIGN KEY (authors_id) REFERENCES authors(authors_id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (authors_fullname, authors_birthyear, authors_price, authors_publishyear) VALUES
('Nguyễn Nhật Ánh', '1955', 50000, '2000-01-01'),
('Agatha Christie', '1890', 80000, '1950-01-01'),
('Dale Carnegie', '1888', 70000, '1940-01-01');

INSERT INTO books (books_name, books_category, books_price, books_publishyear, authors_id) VALUES
('Mắt Biếc', 'Văn học', '90000', '1990-01-01', 1),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', '95000', '2010-01-01', 1),
('Án mạng trên sông Nile', 'Trinh thám', '120000', '1937-01-01', 2),
('Vụ án ABC', 'Trinh thám', '110000', '1936-01-01', 2),
('Đắc Nhân Tâm', 'Kỹ năng', '150000', '1936-01-01', 3),
('Quẳng gánh lo đi', 'Kỹ năng', '140000', '1948-01-01', 3),
('Sherlock Holmes', 'Trinh thám', '130000', '1892-01-01', 2),
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', '100000', '2008-01-01', 1);

INSERT INTO customers (full_name, email, phone) VALUES
('Nguyễn Văn A', 'a@gmail.com', '0900000001'),
('Trần Thị B', 'b@gmail.com', '0900000002'),
('Lê Văn C', 'c@gmail.com', '0900000003'),
('Phạm Thị D', 'd@gmail.com', '0900000004'),
('Hoàng Văn E', 'e@gmail.com', '0900000005');

INSERT INTO customers (full_name, email, phone) VALUES
('Nguyễn Văn F', 'a@gmail.com', '0900000006');