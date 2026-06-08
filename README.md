# SQL-Data-Management-Glasgow

**MGT5492 Data Management and Engineering · University of Glasgow · MSc Business Analytics 2025–26**

Two-part individual project applying data management theory to a real-world Tesco PLC scenario. Assessment 1 critically evaluated Tesco's data governance using the DAMA-DMBOK framework and identified normalisation and compliance failures. Assessment 2 designed and implemented a corrected relational database system in MySQL addressing those exact issues — with advanced SQL queries, index optimisation, role-based security, and integrity testing.

---

## Project Narrative

**Assessment 1 (25%)** analysed Tesco PLC's data management practices using DAMA-DMBOK. Key findings:
- Tesco's legacy databases (alongside its Microsoft Azure Data Lake) caused **latency and redundancy** — customer names and addresses stored repeatedly in transaction tables, violating **2NF**
- **Missing FK relationships** between the sales and inventory tables led to inconsistent inventory management
- **GDPR exposure** from Clubcard loyalty data — name, phone, email, address — at risk of breach via third-party cloud, carrying up to **4% global annual turnover** penalties

**Assessment 2 (75%)** designed a normalised database system for Tesco that directly addresses those findings — master tables for customers, products, and stores linked via FK constraints, CHECK constraints enforcing data integrity, role-based access control, and a documented test log.

---

## Impact Highlights

- Designed a **6-table 3NF schema** for a Tesco retail environment modelling 60 customers, 59 UK stores, 65 products, 60 orders, 187 order line items, and per-store inventory — enforcing referential integrity with 8 FK constraints, CHECK constraints, and a UNIQUE composite key on inventory, directly resolving the 2NF redundancy and missing FK issues identified in Assessment 1
- Implemented **9 advanced SQL queries** including window functions (RANK, SUM OVER for running totals), CASE-based customer segmentation (High / Medium / Low value), correlated subquery spend comparison against cohort average, and inventory reorder alerts — all mapped to real Tesco business decisions
- Applied **role-based access control** with two MySQL user roles (`report_analyst` — SELECT only; `inventory_clerk` — SELECT + UPDATE on inventory), addressing GDPR access control risks identified in Assessment 1, and validated constraints via a structured `test_log` table with 3 integrity tests
- Produced **EXPLAIN-based optimisation evidence** on store revenue and customer spend ranking queries, with composite indexes on `orders(store_id, order_date)` and `inventory(store_id, prod_id)` and covering indexes on all FK join columns

---

## Repo Structure

```
SQL-Data-Management-Glasgow/
│
├── README.md                                  ← You are here
├── 3169652R_MGT5492_Assessment1.docx          ← Assessment 1: DAMA-DMBOK evaluation of Tesco
├── 3169652R_MGT5492_Assessment2_Report.docx  ← Assessment 2: full design report (ERD, analysis)
├── 3169652R_MGT5492_Assessment2_Scripts.sql  ← Schema, data, queries, security, test log
├── tesco_db_customers.sql                     ← MySQL dump: customers (60 rows)
├── tesco_db_stores.sql                        ← MySQL dump: stores (59 UK locations)
├── tesco_db_products.sql                      ← MySQL dump: products (65 rows, 12 categories)
├── tesco_db_orders.sql                        ← MySQL dump: orders (60 rows)
├── tesco_db_order_items.sql                   ← MySQL dump: order_items (187 rows)
├── tesco_db_inventory.sql                     ← MySQL dump: inventory (60 rows)
└── tesco_db_test_log.sql                      ← MySQL dump: integrity test log (3 tests)
```

---

## Schema Design

Follows **Third Normal Form (3NF)** — master tables for customers, products, and stores, with transactional tables linking via FK constraints. Directly resolves the 2NF violations identified in Assessment 1.

```
customers ──< orders >── stores
                │
           order_items >── products
                │
           inventory (store_id + prod_id UNIQUE)
                │
           test_log (constraint validation)
```

| Table | Rows | Key Constraints |
|---|---|---|
| `customers` | 60 | PK, UNIQUE email, index on email |
| `stores` | 59 | PK |
| `products` | 65 | PK, CHECK unit_price > 0, index on category |
| `orders` | 60 | PK, FK → customers + stores, CHECK total_amount ≥ 0, composite index on (store_id, order_date) |
| `order_items` | 187 | PK, FK → orders (CASCADE) + products (RESTRICT), CHECK quantity > 0, line_total ≥ 0 |
| `inventory` | 60 | PK, UNIQUE(store_id, prod_id), FK → stores (CASCADE) + products (RESTRICT), CHECK constraints |
| `test_log` | 3 | Integrity test documentation (expected vs. actual results) |

---

## Advanced SQL Queries

| # | Technique | Business Purpose |
|---|---|---|
| 1 | Multi-table JOIN | Order summary — customer, store, date, amount |
| 2 | JOIN + GROUP BY | Total revenue ranked by store |
| 3 | JOIN + GROUP BY + LIMIT | Top 5 customers by spend |
| 4 | JOIN + HAVING | Products generating over £50 revenue |
| 5 | Window — RANK() | Customer spend ranking across all customers |
| 6 | CASE + LEFT JOIN | Customer segmentation: High / Medium / Low value |
| 7 | Correlated subquery | Customers spending above cohort average |
| 8 | CASE + inventory JOIN | Reorder alert — flags stock at or below reorder level |
| 9 | Window — SUM OVER | Running daily sales total per store |

---

## Optimisation

EXPLAIN analysis on two high-use queries:
- **Store revenue** — composite index `idx_store_order_date` on `orders(store_id, order_date)` avoids full table scan on the orders join
- **Customer spend ranking** — subquery materialisation confirmed; `idx_email_cust` on `customers(email)` supports lookup performance

---

## Security — Role-Based Access Control

Designed to address the GDPR access control risks identified in Assessment 1.

| Role | Tables | Privileges |
|---|---|---|
| `report_analyst` | customers, orders, order_items, stores, products | SELECT only |
| `inventory_clerk` | inventory, products, stores | SELECT + UPDATE on inventory |

---

## Integrity Testing

| Test | Description | Result |
|---|---|---|
| FK orders → customers | Insert order with non-existent cust_id | Error generated as expected ✅ |
| CHECK total_amount | Insert order with negative total_amount | Insert rejected as expected ✅ |
| UNIQUE inventory | Insert duplicate (store_id, prod_id) in inventory | Insert rejected as expected ✅ |

---

## Tech Stack

| Tool | Purpose |
|---|---|
| MySQL 8.0 | Database engine (InnoDB, utf8mb4) |
| SQL | Schema design, advanced querying, security |
| DAMA-DMBOK | Data governance framework (Assessment 1 evaluation) |
| UK GDPR / DPA 2018 | Regulatory context for access control and compliance design |

---

## Academic Context

**MGT5492 Data Management and Engineering** · University of Glasgow, Adam Smith Business School · 2025–26

- Assessment 1 (25%): Critical evaluation of Tesco PLC's data management practices using DAMA-DMBOK · Submitted 11 November 2025
- Assessment 2 (75%): Design and implementation of a relational database system for Tesco · Submitted 9 December 2025

**Pratyush Rastogi** · [LinkedIn](https://www.linkedin.com/in/pratyush-rastogi-483b021bb/) · [GitHub](https://github.com/PratyushRast2k3)
