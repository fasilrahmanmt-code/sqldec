use db1;
create table std1 (id int primary key,name varchar(100));
insert into std1 values (1,"Alice"),
(2   ,"Bob"),      
(3 ,"Charlie");


create table course (course_id int primary key,id int,course_name varchar(100));

insert into course values (101,1,"maths"),
(102,2,"english"),
(103,1,"science"),
(104,3,"history");

select * from course;

-- 1. Show student names with their enrolled course names. (INNER JOIN)





-- 2. Show all students and their courses, even if they are not enrolled in any course. (LEFT JOIN)
-- 3. Show all courses, even if the student data is missing. (RIGHT JOIN or reversed LEFT JOIN)
-- 4. Show students who are enrolled in more than 1 course. (JOIN + GROUP BY + HAVING)