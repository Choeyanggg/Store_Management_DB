USE my_bookshop;
CREATE TABLE stg_book(book_id VARCHAR(255),title VARCHAR(255),auth_id VARCHAR(255));
CREATE TABLE stg_info (
    book_id1 VARCHAR(255), book_id2 VARCHAR(255), genre VARCHAR(255),
    series_id VARCHAR(255), volume_number VARCHAR(255), staff_comment TEXT
);

CREATE TABLE stg_author (
    auth_id VARCHAR(255), first_name VARCHAR(255), last_name VARCHAR(255),
    birthday VARCHAR(255), country_of_residence VARCHAR(255),
    hrs_writing_per_day VARCHAR(255)
);

CREATE TABLE stg_series (
    series_id VARCHAR(255), series_name VARCHAR(255),
    planned_volumes VARCHAR(255), book_tour_events VARCHAR(255)
);

CREATE TABLE stg_publisher (
    pub_id VARCHAR(255), publishing_house VARCHAR(255), city VARCHAR(255),
    state VARCHAR(255), country VARCHAR(255),
    year_established VARCHAR(255), marketing_spend VARCHAR(255)
);

CREATE TABLE stg_edition (
    isbn VARCHAR(255), book_id VARCHAR(255), format VARCHAR(255),
    pub_id VARCHAR(255), publication_date VARCHAR(255), pages VARCHAR(255),
    print_run_size_k VARCHAR(255), price VARCHAR(255)
);

CREATE TABLE stg_award (
    title VARCHAR(255), award_name VARCHAR(255), year_won VARCHAR(255)
);

CREATE TABLE stg_checkouts (
    book_id VARCHAR(255), checkout_month VARCHAR(255),
    number_of_checkouts VARCHAR(255)
);

CREATE TABLE stg_ratings (
    book_id VARCHAR(255), rating VARCHAR(255),
    reviewer_id VARCHAR(255), review_id VARCHAR(255)
);

CREATE TABLE stg_sales_q1 (
    sale_date VARCHAR(255), isbn VARCHAR(255), discount VARCHAR(255),
    item_id VARCHAR(255), order_id VARCHAR(255)
);
CREATE TABLE stg_sales_q2 LIKE stg_sales_q1;
CREATE TABLE stg_sales_q3 LIKE stg_sales_q1;
CREATE TABLE stg_sales_q4 LIKE stg_sales_q1;
SHOW TABLES;