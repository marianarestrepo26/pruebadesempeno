# Fintech Invoice Management System

## Description

This project is a web application for organizing, storing, and managing financial invoice data from Fintech platforms (such as Nequi and Daviplata) for the electric sector in Colombia. It allows for bulk data loading from CSV, CRUD operations for invoices, and advanced queries for financial analysis.

---

## Features

- **Relational Database**: MySQL database normalized to 3NF.
- **Bulk Data Load**: Import data from CSV files into the database.
- **REST API**: Express.js backend with CRUD for invoices and advanced queries.
- **Frontend Dashboard**: Simple Bootstrap-based dashboard for managing invoices.
- **Postman Collection**: All endpoints documented and ready for testing.

---

## Technologies Used

- Node.js (Express)
- MySQL
- Bootstrap 5
- JavaScript (Frontend)
- Postman

---

## Project Structure

```
/backend
  app.js
  env.example
  create_database.sql
  /csv/
    clients.csv
    invoices.csv
    platforms.csv
    transactions.csv

/fontend
  dashboard.html
  main.js
  /scr/
    style.css

/model/
  modelo_relacional.png

/postman/
  fintech_collection.json

README.md
```

---

## How to Run

### 1. Database Setup

- Import the SQL structure:
  ```sh
  mysql -u root -p < backend/create_database.sql
  ```
- Update your `.env` file in `/backend` with your MySQL credentials (see `env.example`).

### 2. Bulk Data Load

- Place your CSV files in `/backend/csv/`.
- Use MySQL's `LOAD DATA LOCAL INFILE` command to import each CSV file into its respective table. Example:
  ```sql
  LOAD DATA LOCAL INFILE 'C:/Users/maria/Music/pd/backend/csv/clients.csv'
  INTO TABLE client
  FIELDS TERMINATED BY ',' 
  ENCLOSED BY '"'
  LINES TERMINATED BY '\n'
  IGNORE 1 ROWS
  (name, email);
  ```
- Repeat for `platforms.csv`, `invoices.csv`, and `transactions.csv`.

### 3. Backend

- Install dependencies:
  ```sh
  cd backend
  npm install
  ```
- Start the server:
  ```sh
  node app.js
  ```
- The API will run on [http://localhost:3000](http://localhost:3000).

### 4. Frontend

- Open `/fontend/dashboard.html` in your browser.
- You can now manage invoices via the dashboard.

### 5. Postman

- Import `/postman/fintech_collection.json` into Postman to test all endpoints.

---

## Normalization

The data model is normalized to the third normal form (3NF):

- **1NF**: All attributes are atomic.
- **2NF**: All non-key attributes are fully functionally dependent on the primary key.
- **3NF**: No transitive dependencies.

See `/model/modelo_relacional.png` for the ERD.

---

## Advanced Queries

- **Total paid by each client**: `/report/total-paid`
- **Pending invoices with client and transaction info**: `/report/pending-invoices`
- **Transactions by platform**: `/report/transactions-by-platform/:platform`

All endpoints are available in the Postman collection.

---

## Developer

- **Name**: Mariana Restrepo Acevedo
- **Clan**: Berners-Lee

---
