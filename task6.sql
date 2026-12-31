use task;

create table students (std_id int primary key,name varchar(100));

insert into students values (1,"alice"),
(2,"Bob"),
(3,"charlie"),
(4,"diana");

create table course (course_id int primary key , std_id int ,course_name varchar(100));

insert into course values (101,1,"math"),
(102,2,"english"),
(103,1,"science"),
(104,3,"history"),
(105,null,"biology");

select * from course;


-- 5. Show students who are not enrolled in any course.

select s.name
from students s
left join course c
on s.std_id=c.std_id
where c.std_id is null;




-- 6. Show all course names with their student names, even if no student is enrolled.

select c.course_name,s.name
from course c
left join students s
on c.std_id=s.std_id;

 -- 7. Show the total number of courses each student is enrolled in.
 
 select s.name,count(c.course_name) as total_course
 from students s
 left join course c
 on s.std_id=c.std_id
 group by s.std_id,s.name;
 
-- 8. Show students and the number of distinct courses each one takes.

 SELECT students.name,
COUNT(DISTINCT course.course_name) AS distinct_courses
FROM students
LEFT JOIN course
ON students.std_id = course.std_id
GROUP BY students.std_id, students.name;

-- 9. Show a list of all student-course pairs, ordered by student name.

 SELECT s.name, c.course_name
FROM students s
INNER JOIN course c
ON s.std_id = c.std_id
ORDER BY s.name ASC;


-- 10. Show course names which are not assigned to any student

SELECT c.course_name
FROM course c
LEFT JOIN students s
ON c.std_id = s.std_id
WHERE s.std_id IS NULL;

