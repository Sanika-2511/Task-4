create database aggregate_practicse;

use aggregate_practicse;

create table Teachers(
id int primary key auto_increment,
name varchar(225),
salary int not null,
subject varchar(225)
);

insert into Teachers(name ,salary,subject) values
("Pooja",25000,"ML"),
("Snehal",30000,"Maths"),
("Sanika",50000,"Python"),
("Vrushali",40000,"Data Base"),
("Anushka",70000,"Physics");

select * from Teachers;


#Performing Aggregate Function on columns
#1.sum
select name,sum(salary) from Teachers
group by name;

#2.count
select id,count(salary) from Teachers 
group by id;

#3.Avg
select name,avg(salary) as "Avg Salary"  from Teachers
group by id;

#4.min
select name,min(salary) as "Minimum salary" from Teachers
group by name
limit 1;

#5.max
select name,max(salary) as "Maximum salary" from Teachers
group by name;
