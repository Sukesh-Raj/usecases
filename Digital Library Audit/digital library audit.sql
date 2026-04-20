create database library;
use library ;

-- Table Creation 

create table Books (
    BookID int primary key,
    Title varchar(150) not null,
    Author varchar(100) not null,
    Category varchar(50) not null,
    TotalCopies int default 1
);

create table Students (
    StudentID int primary key,
    StudentName varchar(100) not null,
    Email varchar(100) unique,
    Department varchar(100),
    JoinDate date
);

create table IssuedBooks (
    IssueID int primary key,
    BookID int not null,
    StudentID int not null,
    IssueDate date not null,
    ReturnDate date null,
    foreign key (BookID) references Books(BookID),
    foreign key (StudentID) references Students(StudentID)
);

-- OVERDUE LOGIC
-- Students who have not returned a book within 14 days from IssueDate

select 
    s.StudentID,
    s.StudentName,
    b.BookID,
    b.Title,
    b.Category,
    i.IssueDate,
    datediff(current_date, i.IssueDate) as DaysOverdue
from IssuedBooks i
join Students s on i.StudentID = s.StudentID
join Books b on i.BookID = b.BookID
where i.ReturnDate is null
  and i.IssueDate < current_date - interval 14 day
order by DaysOverdue desc;

-- Find most borrowed book categories

select 
    b.Category,
    count(*) as TimesBorrowed
from IssuedBooks i
join Books b on i.BookID = b.BookID
group by b.Category
order by TimesBorrowed desc;

-- Remove inactive students who have not borrowed any book in over 3 years

delete from Students
where StudentID not in (
    select distinct StudentID
    from IssuedBooks
    where IssueDate >= current_date - interval 3 year
);