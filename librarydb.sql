CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    BirthYear YEAR
);

CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    AuthorID INT,
    ISBN VARCHAR(20) UNIQUE,
    PublishYear YEAR,
    CopiesAvailable INT DEFAULT 1,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE
);

CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    LoanDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);

INSERT INTO Books (Title, AuthorID, ISBN, PublishYear, CopiesAvailable) VALUES ('FRITZ', 1, '9780439708180', 1999, 1000);
INSERT INTO Books (Title, AuthorID, ISBN, PublishYear, CopiesAvailable) VALUES ('OLD MAN AT THE BRIDGE', 2, '9780439708181', 2000, 3000);
INSERT INTO Books (Title, AuthorID, ISBN, PublishYear, CopiesAvailable) VALUES ('DAFFODILS', 3, '9780439708182', 2001, 199);
INSERT INTO Books (Title, AuthorID, ISBN, PublishYear, CopiesAvailable) VALUES ('Harry Potter and the Sorcerer''s Stone', 1, '9780439708180', 1997, 3);


SELECT 
    l.LoanID,
    b.Title AS BookTitle,
    m.Name AS MemberName,
    l.LoanDate,
    l.ReturnDate
FROM Loans l
JOIN Books b ON l.BookID = b.BookID
JOIN Members m ON l.MemberID = m.MemberID;


