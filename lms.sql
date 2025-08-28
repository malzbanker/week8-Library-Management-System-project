-- ============================================================
-- Project: Library Management System
-- File: library_management.sql
-- Description: Complete MySQL database for managing library
-- Includes tables for Books, Members, Loans, Authors, and Genres
-- ============================================================

-- ============================================================
-- DROP TABLES IF THEY EXIST (to avoid conflicts when re-importing)
-- ============================================================
DROP TABLE IF EXISTS BookAuthors;
DROP TABLE IF EXISTS Loans;
DROP TABLE IF EXISTS Books;
DROP TABLE IF EXISTS Members;
DROP TABLE IF EXISTS Authors;
DROP TABLE IF EXISTS Genres;

-- ============================================================
-- Table: Members
-- Each member has unique MemberID
-- ============================================================
CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    JoinDate DATE DEFAULT CURRENT_DATE
);

-- ============================================================
-- Table: Genres
-- Stores book genres
-- ============================================================
CREATE TABLE Genres (
    GenreID INT AUTO_INCREMENT PRIMARY KEY,
    GenreName VARCHAR(50) UNIQUE NOT NULL
);

-- ============================================================
-- Table: Authors
-- Stores author details
-- ============================================================
CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL
);

-- ============================================================
-- Table: Books
-- Each book belongs to a genre (1-M relationship)
-- ============================================================
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    GenreID INT NOT NULL,
    PublishedYear YEAR,
    ISBN VARCHAR(20) UNIQUE,
    CopiesAvailable INT DEFAULT 1,
    FOREIGN KEY (GenreID) REFERENCES Genres(GenreID)
);

-- ============================================================
-- Table: BookAuthors
-- Many-to-Many relationship between Books and Authors
-- ============================================================
CREATE TABLE BookAuthors (
    BookID INT NOT NULL,
    AuthorID INT NOT NULL,
    PRIMARY KEY (BookID, AuthorID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID) ON DELETE CASCADE
);

-- ============================================================
-- Table: Loans
-- Tracks which member borrowed which book (1-M)
-- ============================================================
CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    MemberID INT NOT NULL,
    BookID INT NOT NULL,
    LoanDate DATE DEFAULT CURRENT_DATE,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

-- ============================================================
-- Sample Data Inserts (Optional)
-- ============================================================

-- Members
INSERT INTO Members (FirstName, LastName, Email) VALUES
('John', 'Doe', 'john.doe@example.com'),
('Jane', 'Smith', 'jane.smith@example.com');

-- Genres
INSERT INTO Genres (GenreName) VALUES
('Science Fiction'),
('Mystery'),
('Fantasy');

-- Authors
INSERT INTO Authors (FirstName, LastName) VALUES
('Isaac', 'Asimov'),
('Agatha', 'Christie'),
('J.K.', 'Rowling');

-- Books
INSERT INTO Books (Title, GenreID, PublishedYear, ISBN, CopiesAvailable) VALUES
('Foundation', 1, 1951, '978-0-553-80371-0', 3),
('Murder on the Orient Express', 2, 1934, '978-0-06-269366-2', 2),
('Harry Potter and the Sorcerer''s Stone', 3, 1997, '978-0-590-35340-3', 5);

-- BookAuthors (Many-to-Many)
INSERT INTO BookAuthors (BookID, AuthorID) VALUES
(1, 1),
(2, 2),
(3, 3);

-- Loans
INSERT INTO Loans (MemberID, BookID, LoanDate) VALUES
(1, 1, '2025-08-01'),
(2, 3, '2025-08-05');
