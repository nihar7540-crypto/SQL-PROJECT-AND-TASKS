create database university_csm;
use university_csm;
create table department(
    departmentid int primary key,
    departmentname varchar(20)
);
create table students(
    studentid int primary key,
    firstname varchar(20),
    lastname varchar(20),
    email varchar(50),
    birthdate date,
    enrollmentdate date
);
create table courses(
    courseid int primary key,
    coursename varchar(20),
    departmentid int,
    credits int,
    foreign key (departmentid) references department(departmentid)
);
create table instructors(
    intructorid int primary key,
    firstname varchar(20),
    lastname varchar(20),
    email varchar(50),
    departmentid int,
    foreign key (departmentid) references department(departmentid)
);
create table enrollments(
    enrollmentid int primary key,
    studentid int,
    courseid int,
    enrollmentdate date,
    foreign key (studentid) references students(studentid),
    foreign key (courseid) references courses(courseid)
);
show tables;

insert into  department (departmentid,departmentname) values (1,'computer science'),
(2,'mathematics'),
(3,'physics'),
(4,'chemistry'),
(5,'enlish');

insert into students(studentid,firstname,lastname,email,birthdate,enrollmentdate) values
(1,'tarak','mehta','tarak@gmail.com','2000-01-15','2022-08-01'),
(2,'jethalal','gada','jethalal@gmail.com','1999-05-25','2021-08-01'),
(3,'atmaram','bhide','bhide@gmail.com','2002-03-10','2023-08-01'),
(4,'nobita','nobi','nobita@gmail.com','2003-07-18','2024-08-01'),
(5,'munna','bhaiya','munna@gmail.com','2001-11-22','2020-08-01');

insert into courses(courseid,coursename,departmentid,credits) values
(101,'introduction to sql',1,3),
(102,'data structures',2,4),
(103,'linear algebra',2,3),
(104,'calculus',2,4),
(105,'discrete math',2,3);

insert into instructors(intructorid,firstname,lastname,email,departmentid) values
(1,'alice','johnson','alice.johnson@gmail.com',1),
(2,'bob','lee','bob.lee@gmail.com',2),
(3,'sunita','sharma','sunita@gmail.com',1),
(4,'rajesh','iyer','rajesh@gmail.com',3),
(5,'meera','nair','meera@gmail.com',2);

insert into enrollments(enrollmentid,studentid,courseid,enrollmentdate) values
(1,1,101,'2022-08-01'),
(2,2,102,'2021-08-01'),
(3,1,102,'2022-08-05'),
(4,3,101,'2023-08-01'),
(5,4,101,'2024-08-01'),
(6,5,101,'2020-08-01');

select * from department;
select * from students;
select * from courses;
select * from instructors;
select * from enrollments;

insert into department(departmentid,departmentname) values (6,'biology');
insert into students(studentid,firstname,lastname,email,birthdate,enrollmentdate) values (6,'harsh','dave','harsh@gmail.com','2003-05-12','2024-08-01');
insert into courses(courseid,coursename,departmentid,credits) values (106,'botany',6,3);
insert into instructors(intructorid,firstname,lastname,email,departmentid) values (6,'anil','gupta','anil@gmail.com',6);
insert into enrollments(enrollmentid,studentid,courseid,enrollmentdate) values (7,6,106,'2024-08-05');

select * from students;
select * from courses;
select * from instructors;
select * from enrollments;
select * from department;

update students
set email='harsh.new@gmail.com'
where studentid =6;

update courses
set credits =4
where courseid= 106;

update instructors
set email ='anil.new@gmail.com'
where intructorid =6;

update enrollments
set enrollmentdate= '2024-08-10'
where enrollmentid =7;

update department
set departmentname ='life sciences'
where departmentid= 6;

delete from enrollments
where enrollmentid =7;

delete from students
where studentid= 6;

delete from courses
where courseid =106;

delete from instructors
where intructorid= 6;

delete from department
where departmentid =6;


select *
from students
where year(enrollmentdate) > 2022;

select c.courseid,c.coursename,d.departmentname
from courses c,department d
where c.departmentid =d.departmentid
and d.departmentname ='mathematics'
limit 5;

select c.courseid,c.coursename,count(e.studentid) as total_students
from courses c,enrollments e
where c.courseid =e.courseid
group by c.courseid
having total_students > 2;

select s.studentid,s.firstname,s.lastname
from students s
where s.studentid in (
    select e.studentid
    from enrollments e,courses c
    where e.courseid =c.courseid
    and c.coursename ='introduction to sql'
)
and s.studentid in (
    select e.studentid
    from enrollments e,courses c
    where e.courseid =c.courseid
    and c.coursename ='data structures'
);

select distinct s.studentid,s.firstname,s.lastname
from students s,enrollments e,courses c
where s.studentid =e.studentid
and e.courseid =c.courseid
and (c.coursename ='introduction to sql' or c.coursename ='data structures');

select avg(credits) as avg_credits
from courses;

alter table instructors add column salary int;
update instructors set salary =75000 where intructorid =1;
update instructors set salary= 60000 where intructorid =2;
update instructors set salary =85000 where intructorid =3;
update instructors set salary= 55000 where intructorid =4;
update instructors set salary =65000 where intructorid =5;
select max(i.salary) as max_salary
from instructors i,department d
where i.departmentid =d.departmentid
and d.departmentname ='computer science';

select d.departmentname,count(distinct e.studentid) as total_students
from department d
left join courses c on d.departmentid =c.departmentid
left join enrollments e on c.courseid =e.courseid
group by d.departmentname;

select s.studentid,s.firstname,s.lastname,c.coursename
from students s
inner join enrollments e on s.studentid =e.studentid
inner join courses c on e.courseid =c.courseid;

select s.studentid,s.firstname,s.lastname,c.coursename
from students s
left join enrollments e on s.studentid =e.studentid
left join courses c on e.courseid =c.courseid;

select distinct s.studentid,s.firstname,s.lastname
from students s,enrollments e
where s.studentid =e.studentid
and e.courseid in (
    select courseid
    from enrollments
    group by courseid
    having count(studentid) > 3
);

select studentid,firstname,enrollmentdate,year(enrollmentdate) as enroll_year
from students;

select intructorid,concat(firstname,' ',lastname) as full_name
from instructors;

select enrollmentdate,count(studentid) as daily_students,
sum(count(studentid)) over (order by enrollmentdate) as running_total
from enrollments
group by enrollmentdate;

select studentid,firstname,lastname,enrollmentdate,
case
    when (year(curdate()) - year(enrollmentdate)) > 4 then 'senior'
    else 'junior'
end as student_level
from students;