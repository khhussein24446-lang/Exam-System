CREATE table Admin(
 Aid int primary key,
 email varchar(100)not null,
 password varchar(100) not null
);
create table Teatcher(
 Tid int primary key,
name varchar(30) not null,
email varchar(100)not null,
title varchar(100),
grade int check (grade>=100and grade<=0),
 numCourse int ,
 numQuizzes int ,
Cid int,
Qid int,
/*foreign key (Cid) references Course (Cid),
foreign key (Qid) references Quiz (Qid) */
) 
create table Course (
 Cid int primary key,
name varchar(30) not null,
numlessons int ,
category varchar(40),
duration int,
Tid int ,
Aid int,
foreign key (Tid) references Teatcher (Tid),
foreign key (Aid) references Admin (Aid),
);
create table Student (
Sid int primary key,
name varchar(30) not null,
email varchar(100)not null,
numCourse int , 
numQuizzes int ,
Cid int,
Qid int,
/*foreign key (Cid) references Course (Cid),
foreign key (Qid) references Quiz (Qid) 
*/
)
delete from Student   
 create table enroll(
 Eid int primary key identity,
 Sid int,
 Cid int,
foreign key (Cid) references Course (Cid),
foreign key (Sid) references Student (Sid),
unique (Sid,Cid)
 )
create table Quiz (
Qid int primary key,
name varchar(30) not null,
duration int,
Cid int,
Tid int,
foreign key (Cid) references Course (Cid),
foreign key (Tid) references Teatcher (Tid),
)

create table Question(
id int primary key,
texit varchar(max),
type varchar(100),
correctAnswer varchar (max),
 Qid int,
foreign key (Qid) references Quiz (Qid),
)
create table Questionoptions(
Oid int primary key,
texit varchar(max) not null,
id int,
foreign key (id) references Question (id)
)
create table Result (
rid int primary key,
score decimal(5,2),
result varchar (100),
Sid int,
Qid int,
foreign key (Sid) references Student (Sid),
foreign key (Qid) references Quiz (Qid),
)
create table Answer(
Anid int primary key,
answer varchar (max),
Qid int, id int,
foreign key (Qid) references Quiz (Qid),
foreign key (id) references Question (id),
)
alter table Admin add name varchar(100)
-- Admins 20 records
INSERT INTO Admin(Aid,name,email,password)
VALUES
(1,'kholoud','a1@gmail.com','123'),
(2,'Ali','a2@gmail.com','123'),
(3,'Mona','a3@gmail.com','123'),
(4,'Sara','a4@gmail.com','123'),
(5,'Omar','a5@gmail.com','123'),
(6,'Nour','a6@gmail.com','123'),
(7,'Hany','a7@gmail.com','123'),
(8,'Laila','a8@gmail.com','123'),
(9,'Youssef','a9@gmail.com','123'),
(10,'Salma','a10@gmail.com','123'),
(11,'Khaled','a11@gmail.com','123'),
(12,'Nada','a12@gmail.com','123'),
(13,'Mahmoud','a13@gmail.com','123'),
(14,'Aya','a14@gmail.com','123'),
(15,'Mostafa','a15@gmail.com','123'),
(16,'Reem','a16@gmail.com','123'),
(17,'Tamer','a17@gmail.com','123'),
(18,'Mai','a18@gmail.com','123'),
(19,'Karim','a19@gmail.com','123'),
(20,'Huda','a20@gmail.com','123');



-- Teachers
INSERT INTO Teacher(Tid,name,email,title)
VALUES
(1,'Teacher1','t1@gmail.com','C#'),
(2,'Teacher2','t2@gmail.com','SQL'),
(3,'Teacher3','t3@gmail.com','Java'),
(4,'Teacher4','t4@gmail.com','Python'),
(5,'Teacher5','t5@gmail.com','C++'),
(6,'Teacher6','t6@gmail.com','Web'),
(7,'Teacher7','t7@gmail.com','AI'),
(8,'Teacher8','t8@gmail.com','Data'),
(9,'Teacher9','t9@gmail.com','OOP'),
(10,'Teacher10','t10@gmail.com','DB'),
(11,'Teacher11','t11@gmail.com','C#'),
(12,'Teacher12','t12@gmail.com','SQL'),
(13,'Teacher13','t13@gmail.com','Java'),
(14,'Teacher14','t14@gmail.com','Python'),
(15,'Teacher15','t15@gmail.com','Web'),
(16,'Teacher16','t16@gmail.com','AI'),
(17,'Teacher17','t17@gmail.com','DB'),
(18,'Teacher18','t18@gmail.com','OOP'),
(19,'Teacher19','t19@gmail.com','Data'),
(20,'Teacher20','t20@gmail.com','C++');


alter table Student add Grade int not null
-- Students
INSERT INTO Student(Sid,name,email,Grade)
VALUES
(1,'Student1','s1@gmail.com',80),
(2,'Student2','s2@gmail.com',70),
(3,'Student3','s3@gmail.com',90),
(4,'Student4','s4@gmail.com',60),
(5,'Student5','s5@gmail.com',75),
(6,'Student6','s6@gmail.com',88),
(7,'Student7','s7@gmail.com',50),
(8,'Student8','s8@gmail.com',95),
(9,'Student9','s9@gmail.com',66),
(10,'Student10','s10@gmail.com',77),
(11,'Student11','s11@gmail.com',82),
(12,'Student12','s12@gmail.com',73),
(13,'Student13','s13@gmail.com',91),
(14,'Student14','s14@gmail.com',68),
(15,'Student15','s15@gmail.com',85),
(16,'Student16','s16@gmail.com',79),
(17,'Student17','s17@gmail.com',87),
(18,'Student18','s18@gmail.com',92),
(19,'Student19','s19@gmail.com',71),
(20,'Student20','s20@gmail.com',65);



-- Courses
INSERT INTO Course
(Cid,name,numlessons,category,duration,Aid,Tid)
VALUES
(1,'C#',20,'Programming',30,1,1),
(2,'SQL',15,'Database',25,1,2),
(3,'Java',18,'Programming',35,2,3),
(4,'Python',22,'Programming',40,2,4),
(5,'C++',16,'Programming',28,3,5),
(6,'HTML',10,'Web',15,3,6),
(7,'AI',25,'Technology',50,4,7),
(8,'Data Science',30,'Data',60,4,8),
(9,'OOP',20,'Programming',35,5,9),
(10,'Database',14,'Database',20,5,10),
(11,'C# Advanced',25,'Programming',45,6,11),
(12,'SQL Advanced',20,'Database',35,6,12),
(13,'Java OOP',22,'Programming',40,7,13),
(14,'Python AI',30,'AI',60,7,14),
(15,'Web',18,'Web',30,8,15),
(16,'Machine Learning',35,'AI',70,8,16),
(17,'DB Design',15,'Database',25,9,17),
(18,'Algorithms',28,'Programming',55,9,18),
(19,'Networks',20,'Network',40,10,19),
(20,'Software Eng','25','Software',45,10,20);

 insert into enroll(Sid,Cid) values (1,1),(2,3),(4,1),(3,5),(1,3),(1,4),(1,2),(1,6),(3,4),(6,1),(3,9),(9,8),(7,8),(2,7),(2,4),(5,5),(4,4),(6,5),(4,3),(5,3);
-- Quizzes
INSERT INTO Quiz
(Qid,name,duration,Cid,Tid)
VALUES
(1,'C# Quiz 1',30,1,1),
(2,'C# Quiz 2',40,1,1),
(3,'SQL Quiz 1',30,2,2),
(4,'SQL Quiz 2',35,2,2),
(5,'Java Quiz',40,3,3),
(6,'Python Quiz',45,4,4),
(7,'C++ Quiz',30,5,5),
(8,'HTML Quiz',20,6,6),
(9,'AI Quiz',50,7,7),
(10,'Data Quiz',60,8,8),
(11,'OOP Quiz',35,9,9),
(12,'DB Quiz',30,10,10),
(13,'Advanced C#',50,11,11),
(14,'Advanced SQL',45,12,12),
(15,'Java OOP',40,13,13),
(16,'Python AI',60,14,14),
(17,'Web Quiz',30,15,15),
(18,'ML Quiz',70,16,16),
(19,'Design Quiz',30,17,17),
(20,'Algorithm Quiz',55,18,18);



-- Questions
INSERT INTO Question
(id,texit,type,correctAnswer,Qid)
VALUES
(1,'What is class?','Short Answer','blueprint',1),
(2,'C# is language?','True/False','True',1),
(3,'SQL used for?','MCQ','Database',3),
(4,'Java is?','MCQ','Programming',5),
(5,'Python easy?','True/False','True',6),
(6,'C++ supports OOP?','True/False','True',7),
(7,'HTML means?','Short Answer','HyperText',8),
(8,'AI means?','Short Answer','Artificial Intelligence',9),
(9,'Data science uses data?','True/False','True',10),
(10,'OOP has objects?','True/False','True',11),
(11,'Database stores data?','True/False','True',12),
(12,'C# runs on .NET?','True/False','True',13),
(13,'SQL has tables?','True/False','True',14),
(14,'Java has classes?','True/False','True',15),
(15,'Python syntax simple?','True/False','True',16),
(16,'ML uses models?','True/False','True',18),
(17,'Algorithm is steps?','Short Answer','Steps',20),
(18,'Web uses HTML?','True/False','True',17),
(19,'DB design needs keys?','True/False','True',17),
(20,'AI uses algorithms?','True/False','True',9);



-- Options
INSERT INTO Questionoptions
(Oid,texit,id)
VALUES
(1,'blueprint',1),
(2,'code',1),
(3,'True',2),
(4,'False',2),
(5,'Database',3),
(6,'Network',3),
(7,'Programming',4),
(8,'Game',4),
(9,'True',5),
(10,'False',5),
(11,'True',6),
(12,'False',6),
(13,'HyperText',7),
(14,'Text',7),
(15,'Artificial Intelligence',8),
(16,'Internet',8),
(17,'True',9),
(18,'False',9),
(19,'True',10),
(20,'False',10);



INSERT INTO Result
(rid,Sid,Qid,Score,Result)
VALUES
(1,1,1,90,'Pass'),
(2,2,1,70,'Pass'),
(3,3,1,50,'Fail'),
(4,4,2,80,'Pass'),
(5,5,2,60,'Pass'),
(6,6,3,95,'Pass'),
(7,7,3,40,'Fail'),
(8,8,4,88,'Pass'),
(9,9,5,77,'Pass'),
(10,10,6,66,'Pass'),
(11,11,7,55,'Fail'),
(12,12,8,90,'Pass'),
(13,13,9,85,'Pass'),
(14,14,10,75,'Pass'),
(15,15,11,92,'Pass'),
(16,16,12,68,'Pass'),
(17,17,13,89,'Pass'),
(18,18,14,93,'Pass'),
(19,19,15,81,'Pass'),
(20,20,16,87,'Pass');



-- Student Answers
INSERT INTO Answer
(Anid,Qid,id,answer)
VALUES
(1,1,1,'blueprint'),
(2,2,2,'True'),
(3,3,3,'Network'),
(4,4,4,'Programming'),
(5,5,5,'True'),
(6,6,6,'True'),
(7,7,7,'Text'),
(8,8,8,'Artificial Intelligence'),
(9,9,9,'True'),
(10,10,10,'True'),
(11,11,11,'True'),
(12,12,12,'True'),
(13,13,13,'True'),
(14,14,14,'True'),
(15,15,15,'True'),
(16,16,16,'True'),
(17,17,17,'True'),
(18,18,18,'True'),
(19,19,19,'True'),
(20,20,20,'True');

select c.name,t.name,c.category from Course c left join Teacher t on c.Tid=t.Tid ;
select Quiz.name ,count(Question.id)  from Quiz left join Question on Quiz.Qid=Question.Qid group by (Quiz.name)

select Question.texit from Question left join Quiz on Quiz.Qid=Question.Qid

select Student.name,Course.name from Course  join enroll on enroll.Cid=Course.Cid join Student on Student.Sid=enroll.Sid

select count (Quiz.Qid) from Course c join Quiz on Quiz.Cid=c.Cid
select c.name,Teacher.name from Course c left join Teacher on c.Tid=Teacher.Tid 
update Course set duration=50  where Course.Cid=1;
select AVG(duration) from Quiz
select Qid, avg(score) from result group by Qid
 
select s.name, A.answer,Q.correctAnswer,r.score  from Answer A 
join Question Q on A.id=Q.id join Result r on r.Qid=A.Qid
join Student s on s.Sid=r.Sid 

select Course.name ,count (enroll.Sid) from Course join enroll on enroll.Cid= Course.Cid group by (Course.name) having count (enroll.Sid)>5;

select Course.name  from Course  join  Quiz on Course.Cid=Quiz.Cid

alter table Admin add AdminName varchar(50); 

update Admin set AdminName='mai' where Aid=1 

select Admin.AdminName ,Course.name from Course join Admin on Admin.Aid=Course.Aid;

select Student.name,Course.name ,Quiz.name,Result.score,Result.result 
from Result join Quiz on Result.Qid= Quiz.Qid 
join Course on Course.Cid=Quiz.Cid join Student on Student.Qid=Quiz.Qid
group by (Student.name) , (Course.name),(Quiz.name),(Result.result)

 create function GetResult (@score decimal(5,2))
 returns varchar (20) begin declare @result varchar(20)
 if (@score>50)
 set @result='pass'
 else 
 set @result='fail'
 return @result
 end;

 SELECT dbo.GetResult(90)





