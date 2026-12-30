-- 1.Create a table named `students` and insert sample data. Use aggregate functions to answer the followingquestions.

use db1;

create table student (id int primary key,name varchar(100),class varchar(100),marks int);

insert into student values (1, 'Alice', '10A', 78),
(2, 'Bob', '10A', 85),
(3, 'Charlie', '10B', 65),
(4, 'David', '10A', 90),
(5, 'Eva', '10B', 72),
(6, 'Farhan', '10B', 88),
(7, 'Grace', '10A', 91);

select * from student;

-- 1. How many students are there in total? (Use COUNT)

select count(*) from student;
-- 7

-- 2. What is the total sum of all student marks? (Use SUM)

select sum(marks) from student;
-- 569

-- 3 What is the average mark of all students? (Use AVG)

select avg(marks) from student;

-- 81.2857

-- 4. What is the lowest and highest mark? (Use MIN and MAX)

select min(marks) as minimum_marks from student;
select max(marks) as maximum_mafrk from student;


-- 5. What is the average mark per class? (Use GROUP BY + AVG)


select class,avg(marks) as avg_mark_per_class 
from student 
group by class;

-- 6. How many students are there in each class? (Use GROUP BY + COUNT)

select class,count(*) 
from student
group by class;
