create database library;
use library ;

-- Table Creation 

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(150) NOT NULL,
    Author VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    TotalCopies INT DEFAULT 1
);

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Department VARCHAR(100),
    JoinDate DATE
);

CREATE TABLE IssuedBooks (
    IssueID INT PRIMARY KEY,
    BookID INT NOT NULL,
    StudentID INT NOT NULL,
    IssueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID)
);

-- OVERDUE LOGIC
-- Find students who have not returned a book within 14 days from IssueDate

SELECT 
    s.StudentID,
    s.StudentName,
    b.BookID,
    b.Title,
    b.Category,
    i.IssueDate,
    DATEDIFF(CURRENT_DATE, i.IssueDate) AS DaysOverdue
FROM IssuedBooks i
JOIN Students s ON i.StudentID = s.StudentID
JOIN Books b ON i.BookID = b.BookID
WHERE i.ReturnDate IS NULL
  AND i.IssueDate < CURRENT_DATE - INTERVAL 14 DAY
ORDER BY DaysOverdue DESC;

-- Find most borrowed book categories

SELECT 
    b.Category,
    COUNT(*) AS TimesBorrowed
FROM IssuedBooks i
JOIN Books b ON i.BookID = b.BookID
GROUP BY b.Category
ORDER BY TimesBorrowed DESC;

-- Remove inactive students who have not borrowed any book in over 3 years

DELETE FROM Students
WHERE StudentID NOT IN (
    SELECT DISTINCT StudentID
    FROM IssuedBooks
    WHERE IssueDate >= CURRENT_DATE - INTERVAL 3 YEAR
);