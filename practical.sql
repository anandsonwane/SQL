create database banking;
use  banking;

	create table Customers 
	(
		custID varchar(20) Primary key,
		first_name varchar(20) NOT NULL,
		last_name varchar(20) NULL,
		phone_no int,
		address varchar(150),
		dob date,
		is_active boolean
	);
    drop table Customers;
    insert into Customers (custID,first_name,last_name,phone_no,address,dob,is_active)
    values ('c1',"Anand","Sonwane",9826184,"Bangalore",'2002-08-02',True);
    
    insert into customers
    values('c2',"Bhushan","Sonwane",78799,"Pune",'2000-04-25',True);
    
    insert into customers
    values('c2',"Bhushan","Sonwane",78799,"Pune",'2000-04-25',True);
    
    insert into customers
    values('c3',"Arun","Sonwane",99266,"Bpur",'2000-04-25',True);
    
    insert into customers
    values('c4',null,null,null,null,null,True);
    
    alter table customers add constraint primary key (custID);
    alter table customers modify first_name varchar(20) not null;
    alter table customers modify phone_no int unique;

    select * from Customers;
drop table accounts;
	create table Accounts
	(
		account_no int,
		custID varchar(20),
		account_type varchar(15),
		balance float,
        constraint pk_ac_id primary key (account_no),
        constraint fk_cust_id foreign key(custID) references Customers(custID)
	);
    insert into accounts values(1223,'c1','saving',56000);
    insert into accounts values(1234,'c10','saving',56000);
select * from Accounts;
	create table Transaction
	(
		txns_id int,
		txns_type varchar(10),
		txns_date date,
        account_no int,
        status varchar(20)
	);
drop table Employee;
	create table Branch
	(
		branch_name varchar(30),
        branch_code varchar(30),
        location varchar(50)
	);

	create table Products
	(
		prod_id varchar(20),
		product_name varchar(10),
		prod_desc varchar(200)
		
	);

	create table Employee
	(
		EmployeeID varchar(10),
		first_name varchar(20),
		last_name varchar(20),
		salary float,
		branch_code varchar(20)
	);
    
    drop table customers;
    select * from customers;
alter table Customers rename column account_no to acc_no;
select * from Customers;
alter table Customers rename customers;
select * from customers;
alter table customers modify column custID  int;

