# Multi-Branch Retail & Inventory Database System

A relational database architecture designed to manage inventory levels, sales transactions, and profit analytics across multiple retail branches.

## Key Features
- **Normalized Schema (3NF):** Eliminates data redundancy across branches, products, and orders.
- **Automated Stock Deduction:** Uses SQL `Triggers` to automatically update branch inventory upon order creation.
- **Low-Stock Monitoring:** Includes pre-built `Views` to alert branch managers when stock drops below minimum thresholds.
- **Performance Optimization:** Implements composite `Indexes` on high-traffic query columns (`branch_id`, `order_date`, `sku`).
