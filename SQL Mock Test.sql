create database tamil;
use tamil;
create table students(
id int primary key ,
emp_name varchar(50),
age int,
marks int,
city varchar(50)
)
select*from students;
insert into students values(1,"tamil",22,90,"chennai"),(2,"yokesh",23,93,"Ramnad"),
(3,"venkat",24,98,"Dindugul"),(4,"prakash",23,92,"thiruvannamalai");
select emp_name,marks from students;

update students set marks=65 where id=4;
select*from students where marks>80;

select*from students where city="chennai";

select*from students where emp_name like '_A%';

select*from students where age>18;

select*from students where marks between 60 and 80;

select*from students where city !="chennai";

select*from students order by marks desc;

select*from students order by  marks desc limit 5;

select count(*) from students;

select avg(marks) from students;

select max(marks) from students;

select *from students where marks=(select max(marks) from students);

select min(marks)from students;

select * from students where marks=(select min(marks) from students);

select sum(marks) from students;

select city, count(*) as counting from students group by city;

select city, avg(marks) from students group by city;
select city, count(*) from students group by city;

select  city,avg(marks)from students
 group by city 
 having avg(marks)>70;
 
 select city, count(*)from students
 group by city
 having count(*)>3;
 
 create table orders(
 order_id int primary key,
 customer_name varchar(50),
 order_date date,
 amount int
 );
 
select*from orders;

insert into orders values (1,"tamil",'2024-06-02',6000),
(2,"arsha",'2024-06-04',7000), (3,"king",'2024-06-06',8000),
(4,"yoo",'2024-06-08',8000), (5,"prakash",'2024-06-10',10000);
insert into orders values (6,"tamil",curdate(),6000);
insert into orders values (7,"tamil",'2024-06-21',6000);

SELECT *
FROM orders
WHERE order_date >= curdate() - interval 15 day;

SELECT DATEDIFF('2024-06-02', '2024-06-10') AS days_difference;

SELECT YEAR(order_date) AS year
FROM orders;

SELECT month (order_date) AS month
FROM orders;

create  table customers(
id int primary key,
cust_name varchar(255),

city varchar(50)
);
select *from customers;
insert into customers values(1,"tamil","chennai"),(2,"yogesh","Ramnad"),(3,"venkat","Dindugul")
create table orderss(
order_id int primary key,
order_name varchar(50),
cust_id int ,
amount decimal(10,2)
);
drop table orderss;
select*from orderss;
insert into orderss values(1,"laptop",1,60000),(2,"mobile",2,70000),(3,"Tablet",3,80000)
select c.cust_name,o.amount from customers c
inner join orderss o on o.cust_id=c.id

select c.cust_name ,o.order_name from customers c
inner join orderss o on o.order_id=c.id;

select c.cust_name from customers c
inner join orders o on o.order_id=c.id;

select c.cust_name, sum(o.amount) as total_amount
from customers c
inner join orderss o
on c.id = o.cust_id
group by c.cust_name;

create table patient(
patient_id int primary key,
patient_name varchar(50),
age int,
doctor_id int
);
drop table patient;
select*from patient ;
insert into patient values(1,"john",23,1),(2,"sam",35,2),(3,"alias",45,null)

create table doctor(
doctor_id int primary key,
doctor_name varchar(50),
specialization varchar(50)
);

insert into doctor values(1,"tamil","cardiologist"),(2,"yogesh","neurologist"),
(3,"bob","orthopedics")
select*from doctor;

select p.patient_name, d.doctor_name from patient p
inner join doctor d on d.doctor_id=p.patient_id;

create table appointment(
appointment_id int primary key,
patient_id int,
doctor_id int,
appointment_date datetime
);
drop table appointment;
insert into appointment values(1,1,1,'2026-07-24 06:00:00'),(2,2,2,'2026-07-25 05:00:00')
 
create table prescription(
prescription_id int primary key,
appointment_id int,
medicine_name varchar(50)
);
drop table prescription;
insert into prescription values (1,1,"fever"),(2,2,"cold");
select p.patient_name,d.specialization,a.appointment_date from patient p
inner join appointment a on a.patient_id=p.patient_id
inner join doctor d on d.doctor_id=a.doctor_id

SELECT p.patient_name,pr.medicine_name FROM patient p
INNER JOIN appointment a
ON p.patient_id = a.patient_id
INNER JOIN prescription pr
ON a.appointment_id = pr.appointment_id;

SELECT a.appointment_date, p.patient_name,d.doctor_name FROM appointment a
INNER JOIN patient p
ON a.patient_id = p.patient_id
INNER JOIN doctor d
ON a.doctor_id = d.doctor_id;

SELECT p.patient_name,a.appointment_date
FROM patient p
LEFT JOIN appointment a
ON p.patient_id = a.patient_id;

SELECT a.appointment_id, pr.medicine_name
FROM appointment a
LEFT JOIN prescription pr
ON a.appointment_id = pr.appointment_id;

SELECT d.doctor_name, p.patient_name
FROM doctor d
LEFT JOIN appointment a
ON d.doctor_id = a.doctor_id
LEFT JOIN patient p
ON a.patient_id = p.patient_id;

SELECT p.patient_name, d.doctor_name FROM patient p
LEFT JOIN doctor d
ON p.doctor_id = d.doctor_id;

SELECT d.doctor_name, p.patient_name FROM patient p
RIGHT JOIN doctor d
ON p.doctor_id = d.doctor_id;

SELECT pr.medicine_name, a.appointment_date FROM appointment a
RIGHT JOIN prescription pr
ON a.appointment_id = pr.appointment_id;

SELECT p.patient_name,d.doctor_name
FROM patient p
LEFT JOIN doctor d
ON p.doctor_id = d.doctor_id
UNION
SELECT p.patient_name,d.doctor_name
FROM patient p
RIGHT JOIN doctor d
ON p.doctor_id = d.doctor_id;

SELECT d.doctor_name, COUNT(a.appointment_id) AS total_appointments FROM doctor d
INNER JOIN appointment a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_appointments DESC
LIMIT 1;

SELECT p.patient_name
FROM patient p
LEFT JOIN appointment a
ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;

SELECT a.appointment_id, a.appointment_date FROM appointment a
LEFT JOIN prescription pr
ON a.appointment_id = pr.appointment_id
WHERE pr.prescription_id IS NULL;

SELECT d.doctor_name FROM doctor d
LEFT JOIN appointment a
ON d.doctor_id = a.doctor_id
WHERE a.appointment_id IS NULL;

SELECT p.patient_name,d.doctor_name, COUNT(*) AS visit_count FROM appointment a
INNER JOIN patient p
ON a.patient_id = p.patient_id
INNER JOIN doctor d
ON a.doctor_id = d.doctor_id
GROUP BY p.patient_id, d.doctor_id
HAVING COUNT(*) > 1;

SELECT DISTINCT d.doctor_name FROM doctor d
INNER JOIN appointment a
ON d.doctor_id = a.doctor_id
INNER JOIN patient p
ON a.patient_id = p.patient_id
WHERE p.age > 50;

SELECT d.doctor_name,
COUNT(DISTINCT a.patient_id) AS total_patients FROM doctor d
INNER JOIN appointment a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name;

SELECT d.doctor_name,COUNT(DISTINCT a.patient_id) AS total_patients FROM doctor d
INNER JOIN appointment a
ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.doctor_name
ORDER BY total_patients DESC LIMIT 1;

SELECT d.specialization, COUNT(a.appointment_id) AS total_appointments FROM doctor d
INNER JOIN appointment a
ON d.doctor_id = a.doctor_id
GROUP BY d.specialization;

SELECT p.patient_name,COUNT(DISTINCT a.doctor_id) AS doctors_visited
FROM patient p
INNER JOIN appointment a
ON p.patient_id = a.patient_id
GROUP BY p.patient_id, p.patient_name
HAVING COUNT(DISTINCT a.doctor_id) > 1;

SELECT d.doctor_name,COUNT(pr.prescription_id) AS total_prescriptions FROM doctor d
INNER JOIN appointment a
ON d.doctor_id = a.doctor_id
INNER JOIN prescription pr
ON a.appointment_id = pr.appointment_id
GROUP BY d.doctor_id, d.doctor_name;
