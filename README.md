# Bookshop Management Database (`Store_Management_DB`)

A relational database management system built with **MySQL** to model and analyze publishing, catalog management, retail sales, reader ratings, literary awards, and library checkouts for a bookshop ecosystem (`my_bookshop`).

---

## 📋 Table of Contents
- [Overview](#overview)
- [Entity-Relationship (ER) Diagram](#entity-relationship-er-diagram)
- [Database Schema](#database-schema)
- [Key Features & SQL Capabilities](#key-features--sql-capabilities)
- [Tech Stack](#tech-stack)
- [Setup & Installation](#setup--installation)
- [Sample Analytical Queries](#sample-analytical-queries)
- [Author](#author)

---

## 🔍 Overview
`Store_Management_DB` organizes a complete publishing and bookshop dataset across **9 normalized relational tables**, connecting authors, book series, publishers, specific book editions (ISBNs), retail sales transactions, awards, reader reviews, and monthly checkout metrics.

---

## 🔗 Entity-Relationship (ER) Diagram

```mermaid
erDiagram
    AUTHOR ||--o{ BOOK : writes
    SERIES |o--o{ BOOK : groups
    BOOK ||--o{ EDITION : has
    PUBLISHER ||--o{ EDITION : publishes
    EDITION ||--o{ SALES : sold_as
    BOOK ||--o{ AWARD : wins
    BOOK ||--o{ RATINGS : receives
    BOOK ||--o{ CHECKOUTS : borrowed_as

    AUTHOR {
        varchar auth_id PK
        varchar first_name
        varchar last_name
        date birthday
        varchar country_of_residence
        decimal hrs_writing_per_day
    }

    SERIES {
        varchar series_id PK
        varchar series_name
        int planned_volumes
        int book_tour_events
    }

    BOOK {
        varchar book_id PK
        varchar title
        varchar auth_id FK
        varchar genre
        varchar series_id FK
        int volume_number
    }

    PUBLISHER {
        varchar pub_id PK
        varchar publishing_house
        varchar city
        varchar country
        int marketing_spend
    }

    EDITION {
        varchar isbn PK
        varchar book_id FK
        varchar pub_id FK
        varchar format
        date publication_date
        int pages
        decimal price
    }

    SALES {
        int sale_id PK
        date sale_date
        varchar isbn FK
        decimal discount
        varchar item_id
        varchar order_id
        char quarter
    }

    AWARD {
        int award_id PK
        varchar book_id FK
        varchar award_name
        int year_won
    }

    RATINGS {
        int review_id PK
        varchar book_id
        int rating
        int reviewer_id
    }

    CHECKOUTS {
        varchar book_id PK
        int checkout_month PK
        int number_of_checkouts
    }
```

---

## 🗂️ Database Schema

| Table Name | Description | Primary Key(s) | Foreign Key(s) |
| :--- | :--- | :--- | :--- |
| **`AUTHOR`** | Stores author names, birthdates, country of residence, and daily writing hours | `auth_id` | — |
| **`SERIES`** | Tracks multi-volume book series, planned volume counts, and tour events | `series_id` | — |
| **`BOOK`** | Core catalog of book titles, genres, and series volume numbers | `book_id` | `auth_id`, `series_id` |
| **`PUBLISHER`** | Maintains publishing house locations and marketing spend budgets | `pub_id` | — |
| **`EDITION`** | Maps specific ISBNs to formats (Hardcover, Paperback, etc.), page counts, and prices | `isbn` | `book_id`, `pub_id` |
| **`SALES`** | Records individual retail transactions, discounts, order IDs, and fiscal quarters | `sale_id` | `isbn` |
| **`AWARD`** | Logs literary awards won by specific books and the year awarded | `award_id` | `book_id` |
| **`RATINGS`** | Stores reader review scores (`rating`) linked to books and reviewers | `review_id` | `book_id` |
| **`CHECKOUTS`** | Tracks monthly library/lending checkout counts per book using a composite key | `book_id`, `checkout_month` | `book_id` |

---

## ⚙️ Key Features & SQL Capabilities
* **Relational Integrity & Composite Keys:** Models 1-to-many and optional relationships across 9 entities, including composite primary keys (`book_id`, `checkout_month`) in `CHECKOUTS` and nullable series mappings in `BOOK`.
* **Multi-Table Joins:** Connects `AUTHOR` → `BOOK` → `EDITION` → `SALES` and `PUBLISHER` to evaluate revenue, pricing, and royalty/marketing ROI across formats.
* **Aggregations & Window Functions:** Computes average reader ratings, monthly checkout trends, seasonal quarterly sales performance, and top-performing authors/genres.
* **Subqueries & Filtering:** Identifies award-winning titles, standalone vs. series books, and discounted vs. full-price sales velocity.

---

## 🛠️ Tech Stack
* **Database Engine:** MySQL 8.0+ (Docker / Local Instance)
* **Development Environment:** Visual Studio Code with SQLTools
* **Version Control:** Git & GitHub

---

## 🚀 Setup & Installation

### 1. Clone the Repository
```bash
git clone [https://github.com/Choeyanggg/Store_Management_DB.git](https://github.com/Choeyanggg/Store_Management_DB.git)
cd Store_Management_DB
```

### 2. Start MySQL (Docker or Local)
If running via Docker:
```bash
docker start <your-mysql-container-name>
```

### 3. Execute the SQL Script
1. Open VS Code and connect to your MySQL instance via **SQLTools**.
2. Create and select the database:
   ```sql
   CREATE DATABASE IF NOT EXISTS my_bookshop;
   USE my_bookshop;
   ```
3. Open `online_bookstore_project.sql` and execute the queries to create the schema, load data, and run analytical reports.

---

## 📊 Sample Analytical Queries

```sql
-- 1. Top Authors by Net Sales Revenue (Accounting for Discounts)
SELECT 
    a.auth_id,
    CONCAT(a.first_name, ' ', a.last_name) AS author_name,
    COUNT(s.sale_id) AS total_units_sold,
    ROUND(SUM(e.price * (1 - COALESCE(s.discount, 0))), 2) AS net_revenue
FROM SALES s
JOIN EDITION e ON s.isbn = e.isbn
JOIN BOOK b ON e.book_id = b.book_id
JOIN AUTHOR a ON b.auth_id = a.auth_id
GROUP BY a.auth_id, author_name
ORDER BY net_revenue DESC;

-- 2. Average Reader Rating & Total Checkouts for Award-Winning Books
SELECT 
    b.title,
    aw.award_name,
    aw.year_won,
    ROUND(AVG(r.rating), 2) AS avg_rating,
    SUM(c.number_of_checkouts) AS total_checkouts
FROM AWARD aw
JOIN BOOK b ON aw.book_id = b.book_id
LEFT JOIN RATINGS r ON b.book_id = r.book_id
LEFT JOIN CHECKOUTS c ON b.book_id = c.book_id
GROUP BY b.book_id, b.title, aw.award_name, aw.year_won
ORDER BY avg_rating DESC;
```

---
