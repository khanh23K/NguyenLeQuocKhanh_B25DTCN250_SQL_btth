-- Nơi viết các câu lệnh SQL
create database cntt3_database;

use cntt3_database;

create table class (
	class_id int,
    class_name varchar(100) not null unique,
    primary key(class_id)
);

-- Xóa bảng
drop table student;

-- Các thao tác với bảng
create table student (
	student_id int,
    student_name varchar(100) not null,
    age tinyint check(age >= 17),
    gender tinyint default 0,
    email varchar(100) not null unique, 
    class_id int not null,
    primary key(student_id),
    foreign key(class_id) references class(class_id)
);


-- Bài tập tổng hợp 1
create table book(
	book_id char(5),
    book_name varchar(200) not null,
    book_number int check(book_number >=0),
    book_price decimal(10,2) default 5000
);

CREATE TABLE BORROW_BOOKS (
    borrow_id INT AUTO_INCREMENT,
    book_id CHAR(5) NOT NULL,
    borrow_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (borrow_id),
    FOREIGN KEY (book_id) REFERENCES book(book_id)
);
