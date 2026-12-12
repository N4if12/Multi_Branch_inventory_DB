# Multi-Branch Retail & Inventory Database System

A relational database architecture designed to manage inventory levels, sales transactions, and profit analytics across multiple retail branches.

## Key Features
- **Normalized Schema (3NF):** Eliminates data redundancy across branches, products, and orders.
- **Automated Stock Deduction:** Uses SQL `Triggers` to automatically update branch inventory upon order creation.
- **Low-Stock Monitoring:** Includes pre-built `Views` to alert branch managers when stock drops below minimum thresholds.
- **Performance Optimization:** Implements composite `Indexes` on high-traffic query columns (`branch_id`, `order_date`, `sku`).

## How to Run
1. Execute `schema.sql` to create tables and indexes.
2. Execute `queries_and_triggers.sql` to set up automated triggers and views.
3. Execute `seed_data.sql` to populate sample data and test low-stock alerts.

4. ## Database Schema (ERD)
![Database ERD](Multi_branches_Digram_.drawio.png)
