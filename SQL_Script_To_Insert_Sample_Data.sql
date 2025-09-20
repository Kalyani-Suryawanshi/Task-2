use broskies_hub;

-- Insert Books (10 books)
INSERT INTO Books (Title, ISBN, Publisher, YearPublished) VALUES
('SQL Basics', '9781234567890', 'TechPress', 2020),
('Database Design', '9789876543210', 'EduBooks', 2021),
('Advanced SQL', '9781111111111', 'TechPress', 2019),
('Data Science 101', '9782222222222', 'DataWorld', 2022),
('Machine Learning Intro', '9783333333333', 'AI Books', 2021),
('Python Programming', '9784444444444', 'CodePress', 2018),
('Big Data Analytics', '9785555555555', 'DataWorld', 2023),
('Statistics Made Easy', '9786666666666', 'EduBooks', 2020),
('Cloud Computing', '9787777777777', 'TechPress', 2022),
('Deep Learning Guide', '9788888888888', 'AI Books', 2023);

-- Insert Authors (8 authors)
INSERT INTO Authors (Name, Country) VALUES
('John Smith', 'USA'),
('Sarah Johnson', 'UK'),
('David Miller', 'Canada'),
('Emily Davis', 'India'),
('Michael Brown', 'Australia'),
('Sophia Wilson', 'Germany'),
('Daniel Garcia', 'Spain'),
('Olivia Taylor', 'France');

-- Insert Members (8 members)
INSERT INTO Members (Name, Email, Phone, Address) VALUES
('Alice Brown', 'alice@example.com', '9876543210', 'New York'),
('Bob White', 'bob@example.com', '8765432109', 'London'),
('Charlie Green', 'charlie@example.com', '7654321098', 'Toronto'),
('Diana King', 'diana@example.com', '6543210987', 'Sydney'),
('Ethan Lee', 'ethan@example.com', '5432109876', 'Berlin'),
('Fiona Clark', 'fiona@example.com', '4321098765', 'Madrid'),
('George Hall', 'george@example.com', '3210987654', 'Paris'),
('Hannah Scott', 'hannah@example.com', '2109876543', 'Mumbai');

-- Book_Author links (10 entries, some books have multiple authors)
INSERT INTO Book_Author (BookID, AuthorID) VALUES
(1, 1), (1, 2),
(2, 3),
(3, 1), (3, 4),
(4, 4),
(5, 5),
(6, 2), (6, 6),
(7, 7),
(8, 6),
(9, 1), (9, 8),
(10, 5), (10, 7);

-- Borrow Records (15 rows)
INSERT INTO Borrow (BookID, MemberID, BorrowDate, ReturnDate) VALUES
(1, 1, '2025-09-01', '2025-09-10'),
(2, 2, '2025-09-02', NULL),
(3, 3, '2025-09-03', '2025-09-12'),
(4, 4, '2025-09-04', NULL),
(5, 5, '2025-09-05', '2025-09-14'),
(6, 6, '2025-09-06', NULL),
(7, 7, '2025-09-07', '2025-09-15'),
(8, 8, '2025-09-08', NULL),
(9, 1, '2025-09-09', '2025-09-18'),
(10, 2, '2025-09-10', NULL),
(2, 3, '2025-09-11', NULL),
(3, 4, '2025-09-12', NULL),
(4, 5, '2025-09-13', NULL),
(5, 6, '2025-09-14', NULL),
(6, 7, '2025-09-15', NULL);
