create database college_db;
-- drop database college_db; 
use college_db;

create table Students(
student_id int primary key,
    student_name varchar(100) not null
);
insert into Students values
(1, "Ali"),
(2, "Ahmad");
select * from Students;

create table instructors(
instructor_id int primary key,
instructor_name varchar(100) not null,
phone varchar(20) not null
);
insert into instructors values
(101,"Usman", "0344444"),
(102, "Hina", "0355555");
select * from instructors;


create table courses(
course_id varchar(20),
course_name varchar(100),
instructor_id int not null,
constraint fk_course_instructor
foreign key (instructor_id) references instructors(instructor_id)
);
insert into courses values
("C1", "SQL", 101),
("C2", "PHP", 102);
select * from courses;

create table Enrollment(
student_id int not null,
course_id varchar(20) not null,
primary key (student_id, course_id),
constraint fk_enrollment_student
foreign key (student_id) 
references Students(student_id),
constraint fk_enrollment_course 
foreign key (course_id) references courses(course_id)
);

insert into Enrollment values
(1, 'C1'),
(1, 'C2'),
(2, 'C1');
select * from Enrollment;

select
s.student_id,
s.student_name,
c.course_id,
c.course_name,
i.instructor_name as instructor,
i.phone
from Enrollment e
join Students s on s.student_id = e.student_id
join courses c on c.course_id =e.course_id
join instructors i on i.instructor_id = e.instructor_id
order by s.stuent_id, c.course_id 

