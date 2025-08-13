CREATE DATABASE Deloitte;
USE deloitte;
CREATE TABLE User(userid VARCHAR(50) PRIMARY KEY, fullname VARCHAR(100), email VARCHAR(100), username VARCHAR(50), password VARCHAR(100));
CREATE TABLE Expense_Details(Expense_ID INT AUTO_INCREMENT PRIMARY KEY,
    user_ID VARCHAR(50) NOT NULL,
    Expense_Date DATE NOT NULL,
    Expense_Time VARCHAR(20) NOT NULL,
    Expense_Description VARCHAR(1000),
    Expense_Amount DOUBLE NOT NULL,
    CONSTRAINT fk_user
        FOREIGN KEY (user_ID) REFERENCES user(userid)
);

select * from user;

select * from expense_details;
DESCRIBE user;

