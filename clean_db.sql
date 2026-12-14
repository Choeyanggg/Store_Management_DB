create table book(
    book_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    auth_id VARCHAR(10) NOT NULL,
    genre VARCHAR(50),
    series_id VARCHAR(10),
    volume_number INT,
    staff_comment TEXT
);
INSERT INTO book(book_id, title, auth_id, genre, series_id, volume_number, staff_comment)
SELECT b.book_id, b.title, b.auth_id, i.genre, i.series_id,
    CAST(CAST(i.volume_number AS DECIMAL(5,1)) AS SIGNED),
    i.staff_comment
FROM stg_book b join stg_info i
ON b.BookID=CONCAT(i.book_id1,i.book_id2);

CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    sale_date DATE NOT NULL,
    isbn VARCHAR(20) NOT NULL,
    discount DECIMAL(3,2),
    item_id VARCHAR(30) NOT NULL,
    order_id VARCHAR(30) NOT NULL,
    quarter CHAR(2) NOT NULL
);
INSERT INTO sales (sale_date, isbn, discount, item_id, order_id, quarter)
SELECT sale_date, isbn, discount, item_id, order_id, 'Q1' FROM stg_sales_q1
UNION ALL
SELECT sale_date, isbn, discount, item_id, order_id, 'Q2' FROM stg_sales_q2
UNION ALL
SELECT sale_date, isbn, discount, item_id, order_id, 'Q3' FROM stg_sales_q3
UNION ALL
SELECT sale_date, isbn, discount, item_id, order_id, 'Q4' FROM stg_sales_q4;

CREATE TABLE award (
    award_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id VARCHAR(10) NOT NULL,
    award_name VARCHAR(100) NOT NULL,
    year_won INT
);

INSERT INTO award (book_id, award_name, year_won)
SELECT b.book_id, a.award_name, a.year_won
FROM stg_award a
JOIN book b ON b.title = a.title;