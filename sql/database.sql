create database student_task_manager;

use student_task_manager;

create table students(
student_id int primary key auto_increment,
first_name varchar(100),
last_name varchar(100),
gender varchar(20),
mobile_number varchar(100),
email varchar(100),
course_name varchar(100),
admission_date date
);
insert into students
(
first_name,
last_name,
gender,
mobile_number,
email,
course_name,
admission_date
)
values
(
'prajkta',
'shelake',
'female',
'1234567890',
'prajktashelake24@gmail.com',
'python',
CURDATE()
);
use student_task_manager;
update students set first_name = 'pooja', last_name = 'sharma' where student_id = 2;
update students set first_name = 'sakshi', last_name = 'yadav' where student_id = 3;
update students set first_name = 'sita', last_name = 'shelke' where student_id = 4;
update students set first_name = 'devyani', last_name = 'patil' where student_id = 5;
select * from students;

CREATE TABLE attendance
(
  attendance_id INT PRIMARY KEY AUTO_INCREMENT,
  student_id INT,
  attendance_date DATE,
  attendance_status VARCHAR(20),
  foreign key(student_id)
  references students(student_id)
);

show databases;

show tables;

describe attendance;

ALTER TABLE attendance
Add COLUMN remarks TEXT;

SELECT
		students.first_name,
        students.last_name,
        attendance.attendance_date,
        attendance.attendance_status,
        attendance.remarks
	FROM attendance 
    INNER JOIN students
    ON attendance.student_id = students.student_id;
    
    SHOW DATABASE;
    
    create table tasks
    (
		task_id int auto_increment primary key,
        task_name varchar(100) not null,
        due_date date,
        maximum_marks int not null default 100,
        task_description text
     );
     
     show tables;
     
     describe tasks;
     
     CREATE TABLE student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    task_id INT,
    marks_obtainED INT,
    submission_date DATE,
    submission_status VARCHAR (50),
    remarks text,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
);

CREATE TABLE users
(
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100),
    password VARCHAR(100),
    full_name VARCHAR(200)
);

INSERT INTO users
(
    username,
    password,
    full_name
)
VALUES
(
    'prajkta',
    'prajkta@24',
    'Prajkta shelake'
);
show tables;
use student_task_manager;
show database;
show tables;
select * from users;
select * from students;

