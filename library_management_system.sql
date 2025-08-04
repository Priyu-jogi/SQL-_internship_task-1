
CREATE DATABASE library_management_system;
USE library_management_system;

CREATE TABLE Staff (
    staff_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE Readers (
    reader_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    middle_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_no VARCHAR(15),
    class_name VARCHAR(50),
    roll_no VARCHAR(20)
);

CREATE TABLE Books (
    isbn VARCHAR(20) PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    sr_no VARCHAR(30),
    publisher VARCHAR(100),
    price DECIMAL(8, 2),
    category VARCHAR(50)
);

CREATE TABLE AuthSystem (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE,
    password VARCHAR(100)
);

CREATE TABLE Issue (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    reader_id INT,
    isbn VARCHAR(20),
    staff_id INT,
    issue_date DATE,
    FOREIGN KEY (reader_id) REFERENCES Readers(reader_id),
    FOREIGN KEY (isbn) REFERENCES Books(isbn),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
);

CREATE TABLE Reserve (
    reserve_id INT PRIMARY KEY AUTO_INCREMENT,
    reader_id INT,
    isbn VARCHAR(20),
    reserve_date DATE,
    FOREIGN KEY (reader_id) REFERENCES Readers(reader_id),
    FOREIGN KEY (isbn) REFERENCES Books(isbn)
);

CREATE TABLE ReturnBook (
    return_id INT PRIMARY KEY AUTO_INCREMENT,
    reader_id INT,
    isbn VARCHAR(20),
    return_date DATE,
    FOREIGN KEY (reader_id) REFERENCES Readers(reader_id),
    FOREIGN KEY (isbn) REFERENCES Books(isbn)
);

CREATE TABLE KeepsTrack (
    staff_id INT,
    reader_id INT,
    PRIMARY KEY (staff_id, reader_id),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id),
    FOREIGN KEY (reader_id) REFERENCES Readers(reader_id)
);

CREATE TABLE StaffLogin (
    staff_id INT,
    user_id INT,
    PRIMARY KEY (staff_id, user_id),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id),
    FOREIGN KEY (user_id) REFERENCES AuthSystem(user_id)
);

CREATE TABLE ReaderLogin (
    reader_id INT,
    user_id INT,
    PRIMARY KEY (reader_id, user_id),
    FOREIGN KEY (reader_id) REFERENCES Readers(reader_id),
    FOREIGN KEY (user_id) REFERENCES AuthSystem(user_id)
);
