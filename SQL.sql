    SQL 
	Create Database banking;
	 What tables should be in banking 
		- Customers
		- Accounts
		- Products
		- Transactions
		- Branch
		- Employees
	
	
	In Mysql modify is used to modify the colum datatype , In postgress it type 
	cmd mysql alter table customers modify column custID  int;
	cmd postgress alter table customers alter column custID type int
	
Operation          PostgreSQL Syntax                           MySQL Syntax                              Notes
---------------------------------------------------------------------------------------------------------------
Change Type        ALTER TABLE table ALTER COLUMN col TYPE INT  ALTER TABLE table MODIFY COLUMN col INT   PG: ALTER COLUMN, MySQL: MODIFY
Rename Column      ALTER TABLE table RENAME COLUMN old TO new  ALTER TABLE table CHANGE old new INT     MySQL CHANGE needs data type
Add Column         ALTER TABLE table ADD COLUMN col TYPE        Same as PG                               Works same in both
Drop Column        ALTER TABLE table DROP COLUMN col            Same as PG                               Works same in both
Rename Table       ALTER TABLE old_table RENAME TO new_table   RENAME TABLE old_table TO new_table      Syntax slightly different
Set Default        ALTER TABLE table ALTER COLUMN col SET DEFAULT val  Same as PG                      Works same in both
Drop Default       ALTER TABLE table ALTER COLUMN col DROP DEFAULT  Same as PG                         Works same in both


--------------------
SQL CONSTRAINTS : Basically it is setting up rules to the COLUMNS so that it table doesnot 
					have duplicate data.
	Types of CONSTRAINTS
		1. PRIMARY KEY : It doesnt allow the COLUMN should have duplicate data
						   and NULL value to be inserted in the TABLE or COLUMN
						   alter table customers add constraint primary key (custID);

		2. NOT NULL :    It sets the column type should not be null.
						  alter table customers modify first_name varchar(20) not null;
		
		3. UNIQUE :     It sets the value inside the column should be unique.
						Differerence b/w PRIMARY KEY and UNIQUE is 
						PRIMARY KEY : it doesnt allow not null value 
						UNIQUE KEY	: it allows one null in the COLUMN.
						alter table customers modify phone_no int unique;
		
		4. FOREIGN KEY : It checks the value in the parent table.
							FOREIGN key only set up in child table 
							FOREIGN key can be set only when in parent table the COLUMN
							is either UNIQUE or PRIMARY KEY.
							It is parent child mapping 
							example constraint fk_cust_id foreign key(custID) references Customers(custID)
	IMP POINTS TO REMEMBER 
	1. Two ways of creating the CONSTRAINTS
		1. Either by declaring by column name 
		2. at last after declaring the column name 
			advantage is that -> multiple form of primary can be created 
			EX: constraint pk_ac_id primary key (account_no,custID)
				So here primary key will be combination of 2 not single COLUMN
		
		
