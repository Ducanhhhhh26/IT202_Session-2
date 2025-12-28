Create database Ex4;
Use Ex4;
Create table student (
	student_id int primary key unique,
    student_name varchar(50)
);
Create table subject (
	subject_id int primary key unique,
    subject_name varchar (50),
    credit_size int check(credit_size > 0)
);
Create table signup_subject (
	student_id int,
    subject_id int,
    signup_date date,
    foreign key(student_id) references student(student_id),
    foreign key(subject_id) references subject(subject_id)
); 