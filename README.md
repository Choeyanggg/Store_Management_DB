# Store Management Database (`Store_Management_DB`)

A relational database management system built with **MySQL** to handle core store operations, including inventory tracking, customer profiles, order processing, supplier management, and sales analytics.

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
`Store_Management_DB` models an end-to-end retail/bookstore workflow normalized to **3NF (Third Normal Form)** to eliminate data redundancy and enforce referential integrity across transactions, stock levels, and customer records.

---

## 🔗 Entity-Relationship (ER) Diagram

```mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    ORDERS ||--|{ ORDER_ITEMS : contains
    ORDERS ||--o| PAYMENTS : "settled via"
    PRODUCTS ||--o{ ORDER_ITEMS : "included in"
    SUPPLIERS ||--o{ PRODUCTS : supplies

    CUSTOMERS {
        int customer_id PK
        varchar full_name
        varchar email UK
        varchar phone
        varchar address
        datetime created_at
    }

    SUPPLIERS {
        int supplier_id PK
        varchar supplier_name
        varchar contact_email
        varchar phone
    }

    PRODUCTS {
        int product_id PK
        int supplier_id FK
        varchar title
        varchar category
        decimal unit_price
        int stock_quantity
    }

    ORDERS {
        int order_id PK
        int customer_id FK
        datetime order_date
        varchar order_status
        decimal total_amount
    }

    ORDER_ITEMS {
        int order_item_id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal unit_price
    }

    PAYMENTS {
        int payment_id PK
        int order_id FK
        varchar payment_method
        varchar payment_status
        decimal amount_paid
        datetime paid_at
    }
```

---

## 🗂️ Database Schema

| Table Name | Description | Primary Key | Foreign Keys |
| :--- | :--- | :--- | :--- |
| **`customers`** | Stores customer contact details, addresses, and registration dates | `customer_id` | — |
| **`products`** | Tracks item titles, categories, unit prices, and current stock levels | `product_id` | `supplier_id` |
| **`suppliers`** | Maintains vendor/publisher details and contact records | `supplier_id` | — |
| **`orders`** | Records customer order headers, order timestamps, and order status | `order_id` | `customer_id` |
| **`order_items`** | Junction table mapping line-item quantities and unit prices per order | `order_item_id` | `order_id`, `product_id` |
| **`payments`** | Tracks payment methods, transaction statuses, and amounts paid | `payment_id` | `order_id` |

---

## ⚙️ Key Features & SQL Capabilities
* **Data Integrity & Constraints:** Enforces `PRIMARY KEY`, `FOREIGN KEY` (`ON DELETE` / `ON UPDATE`), `NOT NULL`, `UNIQUE`, and `CHECK` constraints (e.g., non-negative stock and price validation).
* **Complex Joins & Subqueries:** Multi-table `INNER JOIN` and `LEFT JOIN` queries to reconcile customer orders, product inventory, and supplier fulfillment.
* **Aggregations & Reporting:** Revenue breakdowns, top-selling products, customer lifetime value (CLV), and low-stock alerts using `GROUP BY`, `HAVING`, and window functions.
* **Database Objects:** Reusable `VIEW`s for sales summaries, `TRIGGER`s for automatic stock deduction on new orders, and `INDEX`es for query optimization.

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
1. Open VS Code and connect to your MySQL server via **SQLTools** (or use the MySQL CLI).
2. Create and select the database:
   ```sql
   CREATE DATABASE IF NOT EXISTS my_bookshop;
   USE my_bookshop;
   ```
3. Open `online_bookstore_project.sql` and execute the script to build all tables, insert sample records, and run the analytical queries.

---

## 📊 Sample Analytical Queries

```sql
-- 1. Top 5 Best-Selling Products by Revenue
SELECT 
    p.product_id,
    p.title,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.title
ORDER BY total_revenue DESC
LIMIT 5;

-- 2. Low-Stock Inventory Alert (Threshold < 10 units)
SELECT 
    product_id,
    title,
    stock_quantity
FROM products
WHERE stock_quantity < 10
ORDER BY stock_quantity ASC;
```

---
