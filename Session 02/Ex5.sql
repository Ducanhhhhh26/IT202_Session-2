create database Ex5;
use Ex5;
Create table subject (
	subject_id int primary key unique,
    subject_name varchar (50),
    credit_size int check(credit_size > 0),
    teacher_id int,
    foreign key(teacher_id) references teacher(teacher_id)
);
Create table teacher(
	teacher_id int primary key,
    teacher_name varchar(50) not null,
    teacher_email varchar(50) not null unique
);
