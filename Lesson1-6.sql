create database session3;
use session3;
-- Bài 1
create table Student(
student_id varchar(10) primary key,
full_name varchar(50) not null,
date_of_birth date,
email varchar(50) unique
);
insert into Student(student_id,full_name,date_of_birth,email)
Values ('SV001','Vu','2006-11-16','duhoang1611@gmail.com'),
		('SV002','Duc','2006-11-16','duhoang1612@gmail.com'),
        ('SV003','Hoang','2006-11-16','duhoang1613@gmail.com'),
        ('SV004','Hoang','2006-11-16','duhoang16@gmail.com'),
        ('SV005','Hoang','2006-11-16','duhoang1606@gmail.com');
Select * From Student;

Select student_id,full_name from Student;
-- Bài 2:
Update Student
set email='hoang1611@gmail.com'
where student_id ='SV003';

Update Student
set date_of_birth='1999-01-01'
where student_id ='SV002';

delete from Student
where student_id='SV005';

Select * From Student;

-- Bài 3:
Create table Subject (
subject_id varchar(10) primary key,
subject_name varchar(50) not null,
credit int check(credit >0)
);

Insert into Subject (subject_id,subject_name,credit)
values('MH001','Lập trình C',3),
		('MH002','Lập trình C++',3),
        ('MH003','Lập trình HTML',4);
        
update Subject
set credit =5
where subject_id='MH001'or subject_id='MH002';

update Subject
set subject_name='Lập trình ReactJS'
where subject_id='MH001';

-- Bài 4:
create table Enrollment (
	student_id varchar(10),
    subject_id varchar(10),
    enroll_date date,
    Primary key (Student_id,Subject_id),
    Foreign Key(Student_id) references Student(Student_id),
	Foreign Key(Subject_id) references Subject(Subject_id)
);
insert into Enrollment (student_id,subject_id,enroll_date)
values ('SV001','MH001','2025-12-29'),
		('SV001','MH002','2025-12-29'),
		('SV002','MH002','2025-12-29');
Select * From Enrollment;
Select *  From Enrollment where student_id='SV001';

-- Bài 6:
Create table Score (
	student_id varchar(10),
    subject_id varchar(10),
    mid_score decimal(4,2) not null check(mid_score between 0 and 10),
    final_score decimal(4,2) not null check(final_score between 0 and 10),
	Primary key (Student_id,Subject_id),
    Foreign Key(Student_id) references Student(Student_id),
	Foreign Key(Subject_id) references Subject(Subject_id)
);
insert into Score (student_id, subject_id, mid_score, final_score)
values ('SV001', 'MH001', 7.50, 8.00),
    ('SV001', 'MH002', 6.50, 7.00),
    ('SV002', 'MH002', 8.00, 9.00);
    
update Score
set final_score = 8.50
WHERE student_id = 'SV001';
Select * from score;
select * from score where final_score >8;




