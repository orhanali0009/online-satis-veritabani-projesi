
#  Online Sales Database Project

This project was developed as part of the **Techcareer SQL Summer Camp**.  
It represents an **online sales system** database designed to manage customers, orders, products, categories, and sellers with realistic relationships and sample data.  
The project demonstrates database design, data generation, and analytical SQL queries for reporting.

---

##  Project Contents

- **`SQLQueries_online_sales.sql`** → Contains all `CREATE TABLE`, `INSERT`, and `UPDATE` commands.  
- **`online_sales_insert_data.sql`** → Automatically generated sample data using the Python Faker library.  
- **`SQL Capstone Project.docx`** → Documentation report describing the design process, SQL queries, and challenges encountered.  
- **`ER_online_sales.png`** → Entity-Relationship (ER) diagram showing the database structure.

---

## 🧱 Database Structure

Main tables included in the project:
- `Musteri` (Customer)  
- `Siparis` (Order)  
- `Siparis_Detay` (Order_Detail)  
- `Urun` (Product)  
- `Kategori` (Category)  
- `Satici` (Seller)

**Relationships:**
- One customer → many orders  
- One order → many order details  
- One product → many order details  
- One category → many products  
- One seller → many products  

---

##  Example Reporting Queries

The project includes SQL reporting queries using `JOIN`, `GROUP BY`, and `HAVING`:
- Top 5 customers with the highest number of orders  
- Top 10 most sold products  
- Top 10 sellers by total revenue  
- Top 3 categories by total revenue  
- Customers with an average order value greater than 1000  

---

## ⚙️ Technologies Used

- **Microsoft SQL Server** – database platform  
- **Python (Faker library)** – data generation for SQL inserts  
- **dbdiagram.io** – ER diagram creation  
- **GitHub** – version control and project hosting  

---

## 👤 Author

**Ali Orhan**  
Techcareer SQL Summer Camp Participant  
2025  

---

## 🔗 Project Repository

You can access all project files here:  
👉 [Online Sales Database Project on GitHub](https://https://github.com/orhanali0009/online-sales-database-project)

