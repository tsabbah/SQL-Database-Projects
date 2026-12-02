IF DB_ID('Laibrary') IS NULL
    CREATE DATABASE Laibrary;
GO

USE Laibrary;
GO

use Laibrary;


create table Authors(
AuthorsID int not null,
Name varchar(50),

Primary key (AuthorsID) 

);







create table Books(
BookID int not null,
Title varchar(100),
ISBN varchar(30) unique not null,
DatePublication date,
TypeBook varchar(50),
Notes varchar(200),

Primary key(BookID)

);



create table BookCopies(
CopyID int not null,
Notes varchar(200),
AvailabilityStatus varchar(20) check (AvailabilityStatus in('Available','borrowed') ),
BookID int not null,

primary key (CopyID), 

constraint FK_Copying_Book Foreign key(BookID) references Books(BookID) 

);


create table AuthorsBook(
AuthorID int not null,
BookID int not null,

Primary key(AuthorID,BookID),

constraint FK_AuthorsBook_Authors Foreign key(AuthorID) references Authors(AuthorsID),
constraint FK_AuthorsBook_Books Foreign key(BookID) references Books(BookID)

);






create table Users(

UsersID int not null,
UsersName varchar(100),
Phone varchar(20),
NoOfCard int unique,

primary key(UsersID) 

);




create table Borrowing(
BorrowingID int not null,
UsersID int NOT NULL,
BookCopiesID int NOT NULL,
BorowingDate date NOT NULL,
DueDate date NOT NULL CHECK (DueDate >= BorowingDate),

primary key(BorrowingID),

constraint FK_Borrowing_BookCopies Foreign key(BookCopiesID) references BookCopies(CopyID),
constraint FK_Borrowing_Users Foreign key(UsersID) references Users(UsersID)

);






create table ReturnBooks(
ReturnBookId int not null,
ReturnDate date not null,
BorrowingID int unique,

Primary key (ReturnBookId), 

constraint FK_ReturnBooks_Borrowing Foreign key(BorrowingID) references Borrowing(BorrowingID)

);





    create table Reservations(
    ReservationsID int not null,
    BookBorrowId int,
    userId int,
    ReservationsOrder int unique not null,

    primary key(ReservationsID),

    constraint FK_Reservations_Barrowing Foreign key(BookBorrowId) references Borrowing (BorrowingID),
    constraint FK_Reservations_users Foreign key(userId) references Users (UsersID)

    );



    create table Notification(
    NotificationID int not null,
    ReturnBooksID int,
    ReservationsID int,

    Primary key(NotificationID),

     constraint FK_Notification_ReturnBooks Foreign key(ReturnBooksID) references ReturnBooks (ReturnBookId),
    constraint FK_Notification_ReservationsID Foreign key(ReservationsID) references Reservations (ReservationsID)

    );




        
        CREATE TABLE FineTypes(
    FineTypeID int NOT NULL,
    FineType varchar(20) NOT NULL
        CHECK (FineType IN ('Late', 'Damage')),
    Rate decimal(10,2) NOT NULL,

    PRIMARY KEY(FineTypeID)
);

   




    create table Fines(
    FinesID int not null,
    Amount decimal(10,2) NOT NULL,
    ReturnBookId int,
     FineTypeID int NOT NULL,

    Primary key(FinesID),

     CONSTRAINT FK_Fines_ReturnBooks
        FOREIGN KEY(ReturnBookID)
        REFERENCES ReturnBooks(ReturnBookID),

         CONSTRAINT FK_Fines_FineTypes
        FOREIGN KEY(FineTypeID)
        REFERENCES FineTypes(FineTypeID)

        );







        GO

CREATE VIEW ReturnBooksWithFine AS
SELECT
    r.ReturnBookID,
    r.ReturnDate,
    r.BorrowingID,
    CASE
        WHEN r.ReturnDate > b.DueDate
        THEN 'Yes'
        ELSE 'No'
    END AS Fine

FROM ReturnBooks r
INNER JOIN Borrowing b
    ON r.BorrowingID = b.BorrowingID;

