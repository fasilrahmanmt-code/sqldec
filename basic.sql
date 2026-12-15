CREATE DATABASE DB1;
use db1;

-- Create table
CREATE TABLE students(
	StudentId int primary key,
    name varchar(50),
    Age int,
    course varchar(100)
    );
    
-- View data 
select * from students;

-- Alter table
Alter Table Students Add email Varchar(50);
alter table students modify column email varchar(200);
alter table students drop column email;

-- Insert data
Insert into students (StudentId,name,age,course) values
(2,'james',22,'cs'),
(3,"rannu",30,"bca"),
(4,"rannu",30,"bca"),
(5,"sinan",20,"bba");

-- Insert partial data
insert into students (studentid,age,course)
values(6,20,"maths");
    
-- Update data
update students set age=25, name="kane" where studentid=2;

-- Delete data
delete from students where studentid=3;

-- Transaction
COMMIT;
ROLLBACK;

-- Delete table
DROP TABLE Students;

-- Remove all data
TRUNCATE TABLE Students;

 
 