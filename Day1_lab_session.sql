use studentrepo;

create table students(
    id int primary key not null,
    sname varchar(255) not null,
    class varchar(255) not null,
    mark int not null,
    gender varchar(255)
    );
    
INSERT INTO students (id, sname, class, mark, gender) VALUES
(1, 'John Deo', 'Four', 75, 'female'),
(2, 'Max Ruin', 'Three', 85, 'male'),
(3, 'Arnold', 'Three', 55, 'male'),
(4, 'Krish Star', 'Four', 60, 'female'),
(5, 'John Mike', 'Four', 60, 'female'),
(6, 'Alex John', 'Four', 55, 'male'),
(7, 'My John Rob', 'Five', 78, 'male'),
(8, 'Asruid', 'Five', 85, 'male'),
(9, 'Tes Qry', 'Six', 78, 'male'),
(10, 'Big John', 'Four', 55, 'female');

select * from students;

update students set mark=70 where id=3;

delete from students where id=9;
select * from students order by mark asc;
select * from students order by mark desc;
select * from students where mark = (select max(mark) from students);
select * from students where mark = (select min(mark) from students);

select count(*) as Total_Females from students where gender="female";

CREATE TABLE studentss (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    age INT,
    marks INT
);
INSERT INTO studentss VALUES (1, 'Ravi', 'CSE', 20, 75);

INSERT INTO studentss VALUES
(2, 'Anu', 'ECE', 21, 82),
(3, 'Kiran', 'MECH', 22, 65),
(4, 'Sita', 'CSE', 19, 90);

INSERT INTO studentss VALUES (5, 'Mani', 'EEE', 20, NULL);

INSERT INTO studentss (student_id, name, department)
VALUES (6, 'Arun', 'CSE');

INSERT INTO studentss VALUES (7, 'Divya', 'ECE', 21, 85);

SELECT * FROM studentss;
SELECT name, department FROM studentss;
SELECT * FROM studentss WHERE department = 'CSE';
SELECT * FROM studentss WHERE marks > 70;
SELECT * FROM studentss WHERE age BETWEEN 18 AND 22;


UPDATE studentss SET marks = 88 WHERE student_id = 1;
UPDATE studentss SET marks = marks + 5;
UPDATE studentss SET department = 'CSE' WHERE student_id = 3;
SET SQL_SAFE_UPDATES = 0; 
UPDATE studentss SET marks = 0 WHERE marks IS NULL;
UPDATE studentss SET age = age + 1 WHERE department = 'ECE';

DELETE FROM studentss WHERE student_id = 2;
DELETE FROM studentss WHERE marks < 40;
DELETE FROM studentss WHERE department = 'MECH';
DELETE FROM studentss;













