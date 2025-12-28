	CREATE database Ex7;
	USE  Ex7;

	CREATE table class(
			class_id int primary key,
			class_name varchar(50)not null,
			study_year char(10)
	);
	Create table student(
			student_id int primary key,
			student_name varchar(50) unique not null,
			date_of_birth datetime,
			class_id int,
			foreign key (class_id) references class(class_id)
	);
	Create table subject (
		subject_id int primary key unique,
		subject_name varchar (50) not null,
		credit_size int check(credit_size > 0),
          teacher_id int,
		foreign key (teacher_id) references teacher(teacher_id)
	);
	Create table teacher(
		teacher_id int primary key,
		teacher_name varchar(50) not null,
		teacher_email varchar(50) not null unique
	);
	Create table enrollment (
		student_id int,
		subject_id int,
		signup_date date,
		PRIMARY KEY (student_id, subject_id),
		foreign key(student_id) references student(student_id),
		foreign key(subject_id) references subject(subject_id)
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