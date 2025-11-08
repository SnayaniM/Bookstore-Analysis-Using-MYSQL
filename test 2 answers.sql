--- Q1
create database test2;
use test2;
create table person(
personid int,
lastname varchar(30),
firstname varchar (30));
insert into person value
(1,"Wang","Allen"),
(2,"Alice","Bob");
create table address(
addressid int,
personid int,
city varchar(30),
State varchar (30));
insert into address value
(1,2,"New york city","New York"),
(2,3,"leetcode","california");
use besant;
select p.firstname, p.lastname, a.city, a.state
from person as p
Left join address as a
on p.personid = a.personid;

-- Q2

create table customer(
id int,
name varchar(30),
refree_id int );
drop table customer;
describe customer;
insert into customer values
(1,"will",null),
(2,"jane",null),
(3,"alex",2),
(4,"bill",null),
(5,"zack",1),
(6,"mark",2);
use test2;
select name from customer
where refree_id is null or refree_id<>2;
select name from customer
where refree_id <>2 or refree_id is null;

-- Q3
use test2;
create table customers(
id int,
name varchar(30));
drop table customers;
insert into customers value
(1,"joe"),
(2,"henry"),
(3,"sam"),
(4,"max");
drop table orders;
create table orders(
id int,
customerid int);
insert into orders value
(1,3),
(2,1);
Select name
from customers
left join orders
on customers.id = orders.customerid
where orders.customerid is null;

-- Q4
use test2;
drop table emp;
Create table emp(
emp_id int,
name varchar(30),
supervisor int,
salary int);
insert into emp value
(3, "Brad",null,4000),
(1, "John",3,1000),
(2, "Dan",3,2000),
(4, "Thomas",3,4000);
create table bonus(
emp_id int,
bonus int);
insert into bonus value
(2,500),
(4,2000);
select e.name, b.bonus
from emp as e
left join bonus as b
on e.emp_id = b.emp_id
where  b.bonus is null or  b.bonus < 1000;

-- q5
use test2;
create table order1(
ordernumber int,
customer_number int);
insert into order1 value
(1,1),
(2,2),
(3,3),
(4,3);
select customer_number
from order1
group by customer_number
order by count(ordernumber) Desc
limit 1;


