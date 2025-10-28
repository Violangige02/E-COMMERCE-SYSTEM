E-commerce Database System

A relational database project built using MariaDB, designed to simulate a simple e-commerce system with customers, products, orders, payments, and order items.

⚙️ Features

Relational schema with five tables
Foreign keys for relationships
Views, Stored Procedures, and Triggers for automation
Sample seed data for quick testing

🗃️ Database Schema
Database name: ecommerce_db
Tables:
customers – stores customer details
products – holds product info and stock
orders – tracks customer orders
order_items – connects products to orders
payments – records transactions

🧩 Advanced Components
View: customer_order_summary — shows each customer’s total orders and spending
Trigger: update_stock_after_order — automatically updates product stock when an order is made
Procedure: get_customer_orders(cust_id) — retrieves all orders for a specific customer