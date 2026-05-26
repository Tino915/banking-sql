CREATE DATABASE banking_system;

USE banking_system;

CREATE TABLE customers( customer_id INT PRIMARY KEY AUTO_INCREMENT,
first_name varchar(50) NOT NULL, 
last_name varchar(50) NOT NULL, 
email varchar(100) UNIQUE,
phone varchar(10)
);

CREATE TABLE accounts( account_id INT PRIMARY KEY AUTO_INCREMENT, 
customer_id INT, 
account_type varchar(20), 
balance decimal(10,2) DEFAULT 0,
FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE transactions( transaction_id INT PRIMARY KEY AUTO_INCREMENT,
account_id INT,
transaction_type varchar(20),
amount decimal(10,2),
transaction_date timestamp DEFAULT CURRENT_TIME,
FOREIGN KEY (account_id) REFERENCES accountss(account_id)
);

CREATE TABLE staff( staff_id INT PRIMARY KEY AUTO_INCREMENT,
username varchar(50) UNIQUE,
password varchar(100) 
);

CREATE TABLE transfers( transfer_id INT PRIMARY KEY AUTO_INCREMENT,
from_account INT, 
to_account INT, 
amount decimal(10,2), 
FOREIGN KEY (from_account) REFERENCES accounts(account_id),
FOREIGN KEY (to_account) REFERENCES accounts(account_id),
);

INSERT INTO customers(first_name,last_name,email,phone)
VALUES 
('John','Doe','john@gmail.com','0843801051'),
('Mary','Smith','mary@gmail.com','0743115858'),
('Eric','Doom','eric@gmail.com','0631001158'),
('Tino','Reddy','tino@gmail.com','0612343021'),
('Defy','Brown','defy@gmail.com','0781110045');




INSERT INTO accounts(customer_id,account_type,balance)
VALUES 
(1,'Savings',5000),
(2,'Fixed',8000),
(3,'Savings',2000),
(4,'Fixed',10000),
(5,'Savings',4000);



