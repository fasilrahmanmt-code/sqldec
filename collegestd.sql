create database college_db;
use college_db;

create table student (
studebt_id varchar(10) not null primary key,
student_name varchar(20) not null,
age int not null,
place varchar(20) not null 
);

insert into student (studebt_id,student_name,age,place) values 
("s1","Alexa",21,"Delhi"),
("s2","maria",22,"delhi");

select * from student;

delete from student where studebt_id="s2";

update student set student_name="ronaldo", place="mumbai" where studebt_id="s1";

alter table student add email varchar(255);
alter table student drop column email;
alter table student modify column place varchar(10);

insert into student (studebt_id,student_name,age,place)
values ("s2","alex",21,"Delhi"),
("s3","Maria",22,"Delhi");

commit;

select * from student;

delete from student where studebt_id="s2";

rollback;

select * from student;

update student set student_name="ronaldo",place="mumbai", age=41 where  studebt_id="s1";

commit;

select * from student;

update student set student_name="messi",place="argentina",age=38 where studebt_id="s1";
rollback;
select * from student