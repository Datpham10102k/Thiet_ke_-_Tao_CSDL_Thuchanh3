create database Quanlysinhvien;
use Quanlysinhvien;

create table Class (
class_id int not null auto_increment primary key,
class_name varchar(60) not null,
startdate datetime not null,
status bit 	
);


create table Student(
student_id int not null auto_increment primary key,
student_name varchar(30) not null,
address varchar(50),
phone varchar(20),
status bit,
class_id int not null,
foreign key (class_id) references class(class_id)
);

create table Subject(
Sub_id int not null auto_increment primary key,
sub_name varchar(30) not null,
Credit tinyint not null default 1 check (credit >= 1),
status bit default 1
);

create table mark(
Mark_id int not null auto_increment primary key,
Sub_id int not null,
Student_id int not null,
Mark float default 0 check (Mark between 0 and 100),
ExamTimes tinyint default 1,
unique (Sub_id, Student_id),
foreign key (Sub_id) references subject (Sub_id),
foreign key (Student_id) references Student (student_id) 
);







