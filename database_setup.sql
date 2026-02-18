-- Library Management System Database Schema
-- MySQL Database Setup Script

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS library_system;
USE library_system;

-- Books table
CREATE TABLE IF NOT EXISTS Books (
    BookId INT AUTO_INCREMENT PRIMARY KEY,
    ISBN VARCHAR(20) UNIQUE NOT NULL,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(255) NOT NULL,
    Publisher VARCHAR(255),
    PublicationYear DATE,
    Category VARCHAR(100),
    TotalCopies INT NOT NULL DEFAULT 1,
    AvailableCopies INT NOT NULL DEFAULT 1,
    Price DECIMAL(10, 2),
    Description TEXT,
    CreatedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ModifiedDate TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_title (Title),
    INDEX idx_author (Author),
    INDEX idx_isbn (ISBN),
    INDEX idx_category (Category)
);

-- Members table
CREATE TABLE IF NOT EXISTS Members (
    MemberId INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    Phone VARCHAR(20),
    Address TEXT,
    DateOfBirth DATE,
    MembershipType VARCHAR(50) DEFAULT 'Student',
    MembershipDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ExpiryDate DATE,
    IsActive BOOLEAN DEFAULT TRUE,
    LibraryCardNumber VARCHAR(50) UNIQUE NOT NULL,
    CreatedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ModifiedDate TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_name (LastName, FirstName),
    INDEX idx_email (Email),
    INDEX idx_card_number (LibraryCardNumber),
    INDEX idx_membership_type (MembershipType)
);

-- Loans table
CREATE TABLE IF NOT EXISTS Loans (
    LoanId INT AUTO_INCREMENT PRIMARY KEY,
    BookId INT NOT NULL,
    MemberId INT NOT NULL,
    LoanDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    FineAmount DECIMAL(10, 2) DEFAULT 0.00,
    IsReturned BOOLEAN DEFAULT FALSE,
    Status VARCHAR(50) DEFAULT 'Active',
    Notes TEXT,
    CreatedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ModifiedDate TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (BookId) REFERENCES Books(BookId) ON DELETE RESTRICT,
    FOREIGN KEY (MemberId) REFERENCES Members(MemberId) ON DELETE RESTRICT,
    INDEX idx_book_id (BookId),
    INDEX idx_member_id (MemberId),
    INDEX idx_loan_date (LoanDate),
    INDEX idx_due_date (DueDate),
    INDEX idx_status (Status),
    INDEX idx_is_returned (IsReturned)
);

-- Insert sample data for testing
INSERT IGNORE INTO Books (ISBN, Title, Author, Publisher, PublicationYear, Category, TotalCopies, AvailableCopies, Price, Description) VALUES
('978-0134685991', 'Effective Java', 'Joshua Bloch', 'Addison-Wesley', '2018-01-15', 'Technology', 5, 5, 45.99, 'A comprehensive guide to Java programming best practices.'),
('978-1491904244', 'Clean Code', 'Robert C. Martin', 'Prentice Hall', '2008-08-11', 'Technology', 3, 2, 42.50, 'A handbook of agile software craftsmanship.'),
('978-0735619678', 'Code Complete', 'Steve McConnell', 'Microsoft Press', '2004-06-09', 'Technology', 4, 4, 39.99, 'A practical handbook of software construction.'),
('978-0201633610', 'Design Patterns', 'Erich Gamma', 'Addison-Wesley', '1994-10-31', 'Technology', 2, 1, 54.99, 'Elements of reusable object-oriented software.'),
('978-0321765723', 'The C++ Programming Language', 'Bjarne Stroustrup', 'Addison-Wesley', '2013-05-19', 'Technology', 3, 3, 59.99, 'The definitive guide to C++ programming.'),
('978-1119462276', 'Python Crash Course', 'Eric Matthes', 'No Starch Press', '2015-11-01', 'Technology', 6, 5, 29.95, 'A hands-on, project-based introduction to programming.'),
('978-1491946008', 'Learning JavaScript', 'Ethan Brown', "O'Reilly Media", '2016-09-09', 'Technology', 4, 3, 39.99, 'Essential training for JavaScript developers.'),
('978-1491957660', 'Fluent Python', 'Luciano Ramalho', "O'Reilly Media", '2015-08-20', 'Technology', 2, 2, 49.99, 'Clear, concise, and effective programming.');

INSERT IGNORE INTO Members (FirstName, LastName, Email, Phone, Address, DateOfBirth, MembershipType, ExpiryDate, LibraryCardNumber) VALUES
('John', 'Doe', 'john.doe@email.com', '555-0101', '123 Main St, Anytown, USA', '1990-05-15', 'Student', '2025-12-31', 'LC202312180001'),
('Jane', 'Smith', 'jane.smith@email.com', '555-0102', '456 Oak Ave, Anytown, USA', '1985-08-22', 'Faculty', '2024-12-31', 'LC202312180002'),
('Michael', 'Johnson', 'michael.j@email.com', '555-0103', '789 Pine Rd, Anytown, USA', '1992-03-10', 'Staff', '2025-06-30', 'LC202312180003'),
('Emily', 'Brown', 'emily.brown@email.com', '555-0104', '321 Elm St, Anytown, USA', '1988-11-28', 'Public', '2024-12-31', 'LC202312180004'),
('David', 'Wilson', 'david.wilson@email.com', '555-0105', '654 Maple Dr, Anytown, USA', '1995-07-18', 'Student', '2025-08-31', 'LC202312180005');

-- Insert sample loans
INSERT IGNORE INTO Loans (BookId, MemberId, LoanDate, DueDate, ReturnDate, IsReturned, Status) VALUES
(1, 1, '2023-12-01', '2023-12-15', '2023-12-14', TRUE, 'Returned'),
(2, 2, '2023-12-05', '2023-12-19', NULL, FALSE, 'Active'),
(3, 3, '2023-12-10', '2023-12-24', NULL, FALSE, 'Active'),
(4, 1, '2023-11-20', '2023-12-04', '2023-12-02', TRUE, 'Returned'),
(5, 4, '2023-12-08', '2023-12-22', NULL, FALSE, 'Active');

-- Create views for common queries
CREATE OR REPLACE VIEW ActiveLoans AS
SELECT l.*, b.Title as BookTitle, b.Author as BookAuthor, 
       CONCAT(m.FirstName, ' ', m.LastName) as MemberName, m.Email as MemberEmail
FROM Loans l
INNER JOIN Books b ON l.BookId = b.BookId
INNER JOIN Members m ON l.MemberId = m.MemberId
WHERE l.IsReturned = FALSE;

CREATE OR REPLACE VIEW OverdueLoans AS
SELECT l.*, b.Title as BookTitle, b.Author as BookAuthor, 
       CONCAT(m.FirstName, ' ', m.LastName) as MemberName, m.Email as MemberEmail,
       DATEDIFF(CURDATE(), l.DueDate) as DaysOverdue
FROM Loans l
INNER JOIN Books b ON l.BookId = b.BookId
INNER JOIN Members m ON l.MemberId = m.MemberId
WHERE l.IsReturned = FALSE AND l.DueDate < CURDATE();

CREATE OR REPLACE VIEW MemberLoanHistory AS
SELECT l.*, b.Title as BookTitle, b.Author as BookAuthor,
       CASE 
           WHEN l.IsReturned = TRUE THEN 'Returned'
           WHEN l.DueDate < CURDATE() THEN 'Overdue'
           ELSE 'Active'
       END as LoanStatus
FROM Loans l
INNER JOIN Books b ON l.BookId = b.BookId
ORDER BY l.LoanDate DESC;

-- Create stored procedures for common operations
DELIMITER //

CREATE PROCEDURE sp_CreateLoan(
    IN p_BookId INT,
    IN p_MemberId INT,
    IN p_LoanDate DATE,
    IN p_DueDate DATE,
    IN p_Notes TEXT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    
    START TRANSACTION;
    
    -- Insert loan record
    INSERT INTO Loans (BookId, MemberId, LoanDate, DueDate, Notes, Status)
    VALUES (p_BookId, p_MemberId, p_LoanDate, p_DueDate, p_Notes, 'Active');
    
    -- Update available copies
    UPDATE Books SET AvailableCopies = AvailableCopies - 1 WHERE BookId = p_BookId;
    
    COMMIT;
END //

CREATE PROCEDURE sp_ReturnBook(
    IN p_LoanId INT,
    IN p_ReturnDate DATE,
    IN p_FineAmount DECIMAL(10,2)
)
BEGIN
    DECLARE v_BookId INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    
    START TRANSACTION;
    
    -- Get book ID
    SELECT BookId INTO v_BookId FROM Loans WHERE LoanId = p_LoanId;
    
    -- Update loan record
    UPDATE Loans 
    SET ReturnDate = p_ReturnDate, 
        IsReturned = TRUE, 
        FineAmount = p_FineAmount,
        Status = 'Returned'
    WHERE LoanId = p_LoanId;
    
    -- Update available copies
    UPDATE Books SET AvailableCopies = AvailableCopies + 1 WHERE BookId = v_BookId;
    
    COMMIT;
END //

DELIMITER ;

-- Grant permissions (adjust as needed for your setup)
-- GRANT SELECT, INSERT, UPDATE, DELETE ON library_system.* TO 'library_user'@'localhost' IDENTIFIED BY 'secure_password';

-- Show database creation summary
SELECT 'Library Management System database setup completed successfully!' as Status;
