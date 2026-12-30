use db1;

create table std (id int primary key,name varchar(100),class varchar(100),marks int);

insert into std values (1, 'Aarav', '10A', 76),
(2, 'Bhavya', '10A', 89),
(3, 'Chirag', '10B', 55),
(4, 'Diya', '10C', 92),
(5, 'Eshan', '10A', 65),
(6, 'Fatima', '10B', 78),
(7, 'Gaurav', '10C', 81),
(8, 'Heena', '10B', 95),
(9, 'Ishaan', '10A', 84),
(10, 'Jiya', '10C', 88);

 select * from std;


-- 1. List all students who scored more than 80 marks. (Use WHERE)

select * from std where marks>80;


-- 2. Show the number of students in each class. (Use GROUP BY + COUNT)

select class,count(*)
from std
group by class;

-- 3. Show the average marks per class. (Use GROUP BY + AVG)

select class,avg(marks) as avg_mark
from  std
group by class;


-- 4. Show only those classes where average marks are greater than 80. (Use GROUP BY + HAVING)
 
 select class,avg(marks)  as mark_greaterthan_80
 from std
 group by class
 having avg(marks)>80;
 
-- 5. List students of class '10B' in ascending order of marks. (Use WHERE + ORDER BY)

select *  from std where class="10b" order by class asc;

-- 6. Show the total marks scored by students in each class. (Use GROUP BY + SUM)

select class,sum(marks) as total_mark
from std
group by class;

-- 7. Display students and their marks, sorted from highest to lowest. (Use ORDER BY)

select * from std order by marks desc; 