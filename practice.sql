use task;

create table std (id int primary key, name varchar(50) not null,age int check(age>=5),class varchar(10));

insert into std values (1,"john",20,"A"),
(2,"mani",19,"C"),
(3,"james",21,"B"),
(4,"ranni",18,"D"),
(5,"kannan",14,"A");


create table courses (course_id int primary key,course_name varchar(100) not null,student_id int, foreign key (student_id) references std (id));

insert into courses values (101,"english",1),
(102,"maths",null),
(103,"science",4),
(104,"biology",2),
(105,"english",null),
(106,"maths",3);

-- drop table std , courses;
select * from std;
select * from courses;

-- 4. Write a query to display all students older than 15. (WHERE)
select * from std where age>15;

-- 5. Find total number of students in each class. (GROUP BY + COUNT)
select class,count(class) as total_class
from std
group by class; 

-- 6. Show average age of students per class with more than 1 student. (GROUP BY + HAVING)
select class,avg(age) as average_age
from std
group by class
having count(id)>1;

-- 7. Display students and the course names they are enrolled in. (INNER JOIN)

select s.id,s.name,c.course_name
from std s
inner join courses c
on s.id=c.student_id;

-- 8. List all students with their courses even if they are not enrolled. (LEFT JOIN)
select s.name,c.course_name
from std s 
left join  courses c
on c.student_id=s.id;

-- 9. Show courses with no student assigned. (WHERE student_id IS NULL)

select * from courses where student_id is null;

-- 10. Find students enrolled in more than one course. (GROUP BY + HAVING)

select s.id,s.name,count(c.course_id) as total_courses
from std s
inner join courses c
on s.id=c.student_id
group by s.id,s.name