-- Create database
CREATE DATABASE IF NOT EXISTS library;
USE library;

-- Books table
CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255),
    genre VARCHAR(100),
    publication_year INT,
    isbn VARCHAR(20),
    availability_status VARCHAR(20) DEFAULT 'Available'
);

-- Borrowers table
CREATE TABLE borrowers (
    borrower_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    phone_number VARCHAR(20)
);

-- Borrowed books table
CREATE TABLE borrowed_books (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    borrower_id INT,
    borrow_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (borrower_id) REFERENCES borrowers(borrower_id)
);

-- Reviews table
CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    borrower_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    review_text TEXT,
    review_date DATE,
    FOREIGN KEY (book_id) REFERENCES books(book_id),
    FOREIGN KEY (borrower_id) REFERENCES borrowers(borrower_id)
);

-- Fine table
CREATE TABLE fine (
    fine_id INT AUTO_INCREMENT PRIMARY KEY,
    borrow_id INT,
    fine_amount DECIMAL(10, 2),
    fine_status VARCHAR(50),
    FOREIGN KEY (borrow_id) REFERENCES borrowed_books(borrow_id)
);

-- Trigger to update book availability after borrowing
DELIMITER //
CREATE TRIGGER trg_book_borrowed
AFTER INSERT ON borrowed_books
FOR EACH ROW
BEGIN
    UPDATE books
    SET availability_status = 'Borrowed'
    WHERE book_id = NEW.book_id;
END;
//
DELIMITER ;

-- Stored procedure to return a book and update availability
DELIMITER //
CREATE PROCEDURE return_book(p_borrow_id INT)
BEGIN
    -- Update return date
    UPDATE borrowed_books
    SET return_date = CURRENT_DATE
    WHERE borrow_id = p_borrow_id;

    -- Update book availability
    UPDATE books
    SET availability_status = 'Available'
    WHERE book_id = (
        SELECT book_id FROM borrowed_books WHERE borrow_id = p_borrow_id
    );
END;
//
DELIMITER ;
