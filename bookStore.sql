drop table if exists Books;

create table Books(
	Book_ID SERIAL primary key,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_Year INT,
	Price NUMERIC (10, 2),
	Stock INT
	
);


----0----
drop table if exists customers;


create table customers(
		Customers_id serial PRIMARY KEY,
		Name varchar(100),
		Email varchar (100),
		Phone varchar(15),
		City varchar(50),
		Country varchar(150)
);

drop table if exists orders;


create table Orders(
		Order_ID serial primary key,
		customer_ID INT references Customers(customer_ID),
		Book_ID int references Books (Book_ID),
		Order_Date 	DATE,
		Quantity INT ,
		Total_Amount numeric(10,2)
);

SELECT * FROM BOOKS;
SELECT * FROM Customers;
SELECT * FROM Orders;








