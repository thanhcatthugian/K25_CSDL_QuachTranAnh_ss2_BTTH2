create database ss2btth2;
use ss2btth2;
create table Persons(
personId int primary key,
lastName varchar(255) not null,
firstName varchar(255) not null,
email varchar(100) unique,
address varchar(255),
city varchar(255)
);
create table Hobbies(
id int primary key,
name varchar(100) check(char_length(name) >4),
personId int not null,
foreign key (personId) references Persons (personId)
);
alter table Persons
add column phone char(11)
after address,
drop column city;