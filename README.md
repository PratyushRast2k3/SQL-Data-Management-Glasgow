# SQL-Data-Management-Glasgow
3NF schema design · Window functions · CTEs · GDPR compliance · MySQL | MSc Business Analytics, University of Glasgow
# SQL-Data-Management-Glasgow

**MGT5492 Data Management · University of Glasgow · MSc Business Analytics 2025–26**

Advanced SQL portfolio demonstrating 3NF relational schema design, window functions, CTEs, stored procedures, GDPR compliance queries, and business analytics — applied to a realistic UK retail dataset.

---

## Impact Highlights

- Designed an **8-table 3NF relational schema** with full referential integrity, eliminating transitive dependencies and reducing data redundancy across a retail operations model
- Implemented **5 window function queries** (LAG, RANK, NTILE, rolling averages, running totals) enabling month-on-month revenue tracking and customer spend segmentation across 6 store locations
- Wrote **5 GDPR-compliant SQL procedures** covering Right to Access (Art. 15), Right to Erasure (Art. 17), consent auditing (Art. 7), data minimisation (Art. 5(1)(c)), and retention policy flagging — aligned with UK Data Protection Act 2018
- Built a **customer cohort retention analysis** and low-stock alert system combining window functions with business logic, directly applicable to BI and data analyst workflows

---

## Repo Structure

```
SQL-Data-Management-Glasgow/
│
├── README.md                  ← You are here
└── schema_and_queries.sql     ← Full schema + all queries (8 sections, ~300 lines)
```

### What's inside `schema_and_queries.sql`

| Section | Content |
|---------|---------|
| 1 | Database & table creation — 8-table 3NF schema with FK constraints |
| 2 | Sample data — realistic UK retail dataset across 8 customers, 6 stores, 8 products |
| 3 | Window functions — running totals, LAG, RANK, rolling 3-month avg, NTILE quartiles |
| 4 | CTEs — multi-step segmentation, recursive category hierarchy, anti-join pattern |
| 5 | Stored procedures — order history retrieval + restock with transaction & error handling |
| 6 | Index optimisation — composite and covering indexes for query performance |
| 7 | GDPR compliance — 5 queries covering Art. 7, 15, 17, 5(1)(c), 5(1)(e) |
| 8 | Business analytics — revenue by category (ROLLUP), cohort retention, stock alerts |

---

## Schema Design

The schema follows **Third Normal Form (3NF)** — no transitive dependencies, all non-key attributes depend only on the primary key.

```
customers ──< orders >── stores ──< regions
                │
           order_items >── products ──< categories
                │
           audit_log
```

**Tables:** `customers` · `regions` · `stores` · `categories` · `products` · `orders` · `order_items` · `audit_log`

---

## GDPR Compliance Summary

Aligned with **MGT5492 GDPR module**, **UK Data Protection Act 2018**, and **DAMA-DMBOK** data governance framework.

| GDPR Right | Article | SQL Implementation |
|---|---|---|
| Right to Access | Art. 15 | Full PII retrieval query per customer |
| Right to Erasure | Art. 17 | Anonymisation UPDATE — preserves order records for HMRC compliance |
| Data Minimisation | Art. 5(1)(c) | Audit query flags tables with >2 PII columns |
| Consent Audit | Art. 7 | Identifies pre-GDPR customers and those lacking valid consent |
| Retention Policy | Art. 5(1)(e) | Flags orders older than 7 years for review |

> **Design note:** Anonymisation is used instead of DELETE for the erasure query because HMRC requires financial records to be retained for 6 years. Anonymising PII fields satisfies GDPR Art. 17 while preserving the financial audit trail — a real-world data governance trade-off.

---

## Tech Stack

| Tool | Purpose |
|------|---------|
| MySQL 8.0 | Primary database engine |
| SQL | Schema design, analytics, data governance |
| DAMA-DMBOK | Data governance framework reference |
| UK GDPR / DPA 2018 | Data protection compliance standard |

---

## Academic Context

Completed as part of **MGT5492 Data Management** at the University of Glasgow (Adam Smith Business School, 2025–26). The course covered relational database theory, SQL analytics, data governance frameworks (DAMA-DMBOK), and GDPR compliance — applied to realistic business scenarios.

Key topics covered:
- Entity-Relationship modelling → relational schema translation
- Normalisation (1NF → 2NF → 3NF → BCNF)
- MySQL advanced querying: window functions, CTEs, stored procedures
- Data quality and metadata management (DAMA-DMBOK)
- GDPR data subject rights in a database context
- Data security: role-based access control, encryption at rest

---

**Pratyush Rastogi** · [LinkedIn](https://www.linkedin.com/in/pratyush-rastogi-483b021bb/) · [GitHub](https://github.com/PratyushRast2k3)
