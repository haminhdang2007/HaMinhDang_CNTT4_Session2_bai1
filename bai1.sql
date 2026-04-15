create database BOOKS;
use BOOKS;
create table books(
	id char(5) primary key,
    bookName varchar(200) not null,
    quantity int check(quantity>=0),
    price decimal(6,1) default (5000)
);

alter table books
add input_date date;
select * from books;
create table borrow_books(
	borrowId int auto_increment primary key,
    bookId char(5),
    foreign key (bookId) references books(id),
    borrowDate date default (current_date)
)
