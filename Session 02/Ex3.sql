Create database Ex3;
Use Ex3;
Create table student (
	student_id int primary key unique,
    student_name varchar(50)
);
Create table subject (
	subject_id int primary key unique,
    subject_name varchar (50),
    credit_size int check(credit_size > 0)
);