## 🔹 **Practice Questions**

### **JOIN**

#1. List all books with their authors’ names.
select b.Title, a.Name from books b join book_author ba 
using(bookID) join authors a using(authorID);

#2. Show which members borrowed which books, along with borrow dates.
select m.Name, b.Title, br.BorrowDate from members m 
join borrow br using(MemberID) 
join books b using(bookID) ;

#3. Find the authors of books borrowed by *Alice Brown*.
select m.Name, a.Name as Author_Name, b.Title from members m 
join borrow br using(memberID)
join books b using(bookID)
join book_author ba using(bookID)
join authors a using(authorid) where m.Name = "Alice Brown";


---

### **GROUP BY + Aggregates**

#4. Count how many books each author has written.
select a.Name, count(b.bookID) from authors a join book_author using(authorID)
join books b group by AuthorID ;

#5. Find the total number of books borrowed by each member.
select m.Name, count(b.memberId) as Total from members m join borrow b using(memberid) 
group by MemberID;

---

### **ORDER BY**

#6. List members and the number of books they borrowed, ordered by most borrowed.
select m.Name, count(b.memberId) as Total from members m join borrow b using(memberid) 
group by MemberID order by Total desc;

#7. List authors by the number of books they wrote, from highest to lowest.
SELECT a.Name, COUNT(b.BookID) AS BookCount
FROM Authors a
JOIN Book_Author ba USING (AuthorID)
JOIN Books b USING (BookID)
GROUP BY a.Name
ORDER BY BookCount DESC;

---


### **WHERE (Filtering)**

#8. Find all books published after 2020.
select Title, YearPublished from books where YearPublished > 2020 ;

#9. List members who borrowed books but have **not returned them yet**.
SELECT m.Name AS MemberName, b.Title AS BookTitle, br.BorrowDate
FROM Borrow br
JOIN Members m USING (MemberID)
JOIN Books b USING (BookID)
WHERE br.ReturnDate IS NULL
ORDER BY br.BorrowDate;

#10. Show all books published by “TechPress”.
select Publisher, Title from books where Publisher = "TechPress" ;

#11. Get all borrow records for September 2025.
SELECT * FROM Borrow WHERE MONTH(BorrowDate) = 9 AND YEAR(BorrowDate) = 2025;

---

### **LIMIT**

#12. Show the **top 5 most recently published books**.
select Title, YearPublished from books order by YearPublished desc limit 5 ;

#13. Find the **first 3 members** who borrowed any books.
select m.name, b.BorrowDate from members m join borrow b order by b.BorrowDate limit 3 ;

---

### **Mixed (JOIN + GROUP BY + WHERE + ORDER BY)**

#14. Find the **top 3 members** who borrowed the most books.
select m.Name, count(b.MemberID) as Total from members m join borrow b group by m.Name order by Total limit 3;

#15. Show the **5 most borrowed books** (by title).
SELECT b.Title, COUNT(br.BookID) AS Count FROM Books b
JOIN Borrow br USING(BookID) GROUP BY b.Title
ORDER BY Count DESC LIMIT 5;


---

