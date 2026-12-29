create database task;
use task;

-- 1 > Create a table Departments with columns dept_id, dept_name.
-- Make dept_id the PRIMARY KEY.

create table Department (dept_id int primary key ,dept_name varchar(50));

-- 2 > Try inserting two rows with the same dept_id and check what happens.

insert into Department (dept_id,dept_name) values
(1,"bca"),
(2,"bsc cs"),
(3,"bba");
select *from Department;

-- 3> Create a table Teachers with teacher_id as PRIMARY KEY and teacher_name.

create table Teachers(teacher_id int primary key, teacher_name varchar(50));

-- 4>Create another table Subjects with subject_id, subject_name, and teacher_id.
-- Make teacher_id a FOREIGN KEY referencing Teachers(teacher_id) .

create table Subject (subject_id int primary key, subject_name varchar(50),teacher_id int ,foreign key (teacher_id) references Teachers(teacher_id));


-- 5>Insert valid data into both Teachers and Subjects tables.
-- Then insert one subject with a non-existent teacher_id and observe the error

insert into Teachers (teacher_id,teacher_name) values
(1,"Fasil"),
(2,"sakeer"),
(3,"jayalakshmsi");

insert into Subject (subject_id,subject_name,teacher_id) values 
(101,"bba",1),
(102,"bca",2),
(103,"bsc cs",3);

select * from Teachers;
select * from subject;

--  6 > Create a table Customers with columns cust_id, cust_name, phone, and email .
-- Make cust_id a PRIMARY KEY, and both phone and email UNIQUE.

create table customer (cust_id int primary key,cust_name varchar(50),email varchar(100) unique ,phone int unique);

-- 7> Insert three records where two have the same phone number and check 
-- what error occurs.

insert into customer values (1,"james","jamegmail.com",8086545620),
(2,"jone","jonegmail",8086545620),
(3,"lamin","lamin.gmail",9605689283);

 -- 8 Create a table Library with columns book_id, book_name, and author .
-- Make book_id PRIMARY KEY, and ensure book_name and author are NOT  NULL

create table library (book_id int primary key, book_name varchar(60) not null,author varchar(80) not null);

-- 9 Try inserting a record into Library without providing the authorʼs name.

insert into library values (1,"jungl","james"),
(2,"man");

-- 10 create a table Payments with columns payment_id, amount , and method.
 -- Apply a CHECK constraint so that amount must be between 100 and 10000
 
 create table payment (payment_id int primary key,amount decimal (10,2),method varchar(100),check(amount between 100 and 10000));
 
 -- 11 Insert one valid and one invalid record into Payments and observe the difference.
 
 insert into payment values  (1,2000.00,"gpay"),(2,9000,"card"),(3,100000,"check");
 
 -- 12 Create a table Accounts with columns acc_id, holder_name, balance, and created_onSet a DEFAULT value of 1000 for balance and CURRENT_TIMESTAMP for created_on.
 
 create table Account (acc_id int,holder_name varchar(50),balance decimal (10,2) default 1000,created_on timestamp default current_timestamp);
 
-- 13 Insert one record without specifying balance and verify the default value

insert into account values (1,"fasil",default,default);
select * from account;

-- 14 Create a table Feedback with columns feedback_id, username, and message.Set feedback_id as PRIMARY KEY and AUTO_INCREMENT

create table feedback (fid int primary key auto_increment,username varchar(100) ,message varchar(100));

-- 15 Insert multiple records into Feedback without providing the ID and view the auto-increment result.

insert into feedback (username,message) values ("james","good"),
("rahul","too baD");

select * from feedback;