CREATE database Ex1;
USE  Ex1;

CREATE table class(
		class_id int primary key,
        class_name varchar(50) unique not null,
        study_year char(10)
);
Create table student(
		student_id int primary key,
        student_name varchar(50) unique not null,
        date_of_birth datetime,
        class_id int,
        foreign key (class_id) references class(class_id)
);




class