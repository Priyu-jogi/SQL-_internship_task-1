# 📚 Library Management System – MySQL Database Project

This project represents the **back-end SQL schema for a Library Management System**. It is designed to handle the core data requirements of any basic library, including book inventory, student/reader data, staff records, login authentication, and book transaction operations (issue, return, reserve).

---

## 🏗️ Database: `library_management_system`

This project creates a structured MySQL database with proper normalization and referential integrity. The schema contains multiple interconnected tables that capture different aspects of library operations.

---

## 📂 Tables Overview

### 🔸 1. `Staff`
Stores staff members responsible for issuing and managing books.

| Column       | Data Type     | Description             |
|--------------|----------------|--------------------------|
| staff_id     | INT, PK, AI     | Unique ID for each staff |
| name         | VARCHAR(100)   | Staff member’s name      |

---

### 🔸 2. `Readers`
Stores details of students or users who borrow books from the library.

| Column       | Data Type     | Description                |
|--------------|----------------|-----------------------------|
| reader_id    | INT, PK, AI     | Unique ID for each reader   |
| first_name   | VARCHAR(50)     | First name                  |
| middle_name  | VARCHAR(50)     | Middle name (optional)      |
| last_name    | VARCHAR(50)     | Last name                   |
| phone_no     | VARCHAR(15)     | Contact number              |
| class_name   | VARCHAR(50)     | Class or academic program   |
| roll_no      | VARCHAR(20)     | Student's roll number       |

---

### 🔸 3. `Books`
Maintains the inventory of books in the library.

| Column     | Data Type     | Description              |
|------------|----------------|---------------------------|
| isbn       | VARCHAR(20), PK | Book’s ISBN number        |
| title      | VARCHAR(100)   | Book title                |
| author     | VARCHAR(100)   | Author name               |
| sr_no      | VARCHAR(30)    | Serial number of the book |
| publisher  | VARCHAR(100)   | Publisher name            |
| price      | DECIMAL(8,2)   | Cost of the book          |
| category   | VARCHAR(50)    | Subject/category          |

---

### 🔸 4. `AuthSystem`
Manages user authentication credentials for both readers and staff.

| Column     | Data Type     | Description            |
|------------|----------------|-------------------------|
| user_id    | INT, PK, AI     | Unique user ID          |
| username   | VARCHAR(50)     | Login username          |
| password   | VARCHAR(100)    | Encrypted password      |

---

### 🔸 5. `Issue`
Logs every book issued to a reader by a staff member.

| Column     | Data Type     | Description                |
|------------|----------------|-----------------------------|
| issue_id   | INT, PK, AI     | Unique transaction ID       |
| reader_id  | INT, FK         | Borrower (linked to Readers)|
| isbn       | VARCHAR(20), FK | Book ISBN                   |
| staff_id   | INT, FK         | Staff who issued it         |
| issue_date | DATE            | Date of issue               |

---

### 🔸 6. `Reserve`
Tracks reservations placed by readers for books.

| Column       | Data Type     | Description             |
|--------------|----------------|--------------------------|
| reserve_id   | INT, PK, AI     | Reservation ID           |
| reader_id    | INT, FK         | Reader making reservation|
| isbn         | VARCHAR(20), FK | Book reserved            |
| reserve_date | DATE            | Date of reservation      |

---

### 🔸 7. `ReturnBook`
Records returned books.

| Column      | Data Type     | Description               |
|-------------|----------------|----------------------------|
| return_id   | INT, PK, AI     | Return transaction ID      |
| reader_id   | INT, FK         | Who returned the book      |
| isbn        | VARCHAR(20), FK | Returned book ISBN         |
| return_date | DATE            | Date of return             |

---

### 🔸 8. `KeepsTrack`
Tracks which staff member manages which reader (can be used for supervision or assistance mapping).

| Column     | Data Type     | Description              |
|------------|----------------|---------------------------|
| staff_id   | INT, FK         | Staff member              |
| reader_id  | INT, FK         | Reader supervised         |

---

### 🔸 9. `StaffLogin` and `ReaderLogin`
Link `AuthSystem` credentials to actual readers and staff for secure logins.

---

## 💡 Features Implemented

- Organized and normalized relational database design
- Clearly defined primary and foreign key constraints
- Separate login mapping for staff and readers
- Book transaction tracking with issue, reserve, and return operations
- Staff-to-student mapping for administrative purposes

---

## 🛠️ How to Use

1. Import the SQL script into your MySQL server.
2. Use tools like MySQL Workbench, phpMyAdmin, or terminal to run the script.
3. You can perform CRUD operations (Insert, View, Update, Delete) on each table.
4. You may link this with a frontend or backend app using PHP, Flask, or Java.

---

## 📁 Sample Files (Included in Repository)

- `library_management_system.sql` – Full SQL schema
- `ER-library_management_system.png` – Visual representation of database relationships (ERD)

---

## 📌 Note

This project was created for learning and academic demonstration purposes. Feel free to improve or adapt it further for real-world applications or integration with a web interface.

---

