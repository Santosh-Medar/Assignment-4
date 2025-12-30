--creating database
create database clg_db;
use clg_db;


--creating tables in clg_db database
create table courses(course_id int primary key, course_name varchar(50));

create table stu(stu_id int primary key,stu_name varchar(50),age int,course_id int,foreign key(course_id) references courses(course_id));


--inserting values/data into tables(courses and stu)
insert into courses values(1,'BCA'),(2,'BBA'),(3,'B.Com'),(4,'B.Sc');

insert into stu values(1,'Ram',19,1),(2,'Anil',20,2),(3,'Karthik',21,4),(4,'Priyanka',19,3),(5,'Sneha',20,NULL);


--Joins

--inner join
select stu_name, course_name from stu inner join courses on stu.course_id = courses.course_id;

--left join
select stu_name, course_name from stu left join courses on stu.course_id = courses.course_id;

--right join
select stu_name, course_name from stu right join courses on stu.course_id = courses.course_id;

--cross join
select stu_name, course_name from stu cross join courses;

--self join
select A.stu_name as Student1, B.stu_name as Student2, A.course_id 
from stu A join stu B on A.course_id = B.course_id and A.stu_id <> B.stu_id;


--Subqueries

-- 1. Students older than average age
select stu_name, age from stu where age>(select avg(age) from stu);


-- 2. Students enrolled in BCA
select stu_name from stu where course_id=(select course_id from courses where course_name='BCA');


-- 3. Students in courses with ID greater than average
select s.stu_name, c.course_name from stu s join courses c on s.course_id = c.course_id
where c.course_id > (select AVG(course_id) from courses);


-- 4. Oldest student in each course
select s.stu_name,s.age,c.course_name from stu s join courses c on s.course_id=c.course_id
where s.age=(select MAX(age) from stu  where course_id=s.course_id);

