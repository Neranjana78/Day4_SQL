use 1612sqlday1;

create table Employee(
     EmployeeID int,
     Employeename varchar(255),
     EmployeeDept varchar(255),
     Salary float,
     Designation varchar(255)
);

select * from Employee;

create table Persons (
PersonId int PRIMARY KEY,
LastName varchar(255),
FirstName varchar(255),
Age float
);
 
SELECT * from Persons;
 
INSERT INTO Persons (PersonId,LastName,FirstName,Age)
VALUES ('123' , 'Patil' , 'Harish', 32);
 
create table Orders (
OrderID int NOT NULL,
OrderNumber int NOT NULL,
PersonID int,
PRIMARY KEY (OrderID),
FOREIGN KEY(PersonId) REFERENCES Persons(PersonID)
);
 
select * from Orders;
 
INSERT INTO Orders (OrderID, OrderNumber, PersonID)
VALUES (1, 1232443, 123);


create table student(
      studentid int primary key not null,
      studentname varchar(250) not null,
      phnnumber int unique,
      age int check(age >= 18),
      marks int default 0

);



insert into student(studentid, studentname, phnnumber, age, marks) values (1,"priya",12345,19,80);

alter table student add subjects varchar(50);
select * from student;

alter table student modify marks decimal;

alter table student drop subjects;

truncate table Employee;

alter table student rename column marks to score;
select * from student;
update student set studentname="pooja" where studentid="1";
select * from student;
delete from student where studentid="1";
select * from student;


