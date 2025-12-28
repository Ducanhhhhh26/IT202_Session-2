create database ex6;
use ex6;
Create table student (
	student_id int primary key unique,
    student_name varchar(50)
);
Create table subject (
	subject_id int primary key unique,
    subject_name varchar (50),
    credit_size int check(credit_size > 0)
);
Create table score (
	student_id int,
    subject_id int,
    process_score DECIMAL(4,2) NOT NULL CHECK (process_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) NOT NULL CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, subject_id),
    CONSTRAINT fk_score_student FOREIGN KEY (student_id) REFERENCES student(student_id),
    CONSTRAINT fk_score_subject FOREIGN KEY (subject_id) REFERENCES subject(subject_id)
);