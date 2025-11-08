-- Q1
create database besant;
use besant;
drop table person;
create table person(
id int ,
email varchar(50));
describe table person;
insert into person  values
(1,"jhon@example.com"),
(2,"bob@example.com"),
(3,"jhon@example.com");
select * from person;
select distinct email
from person;

-- Q2
use besant;
drop table person1;
create table person1(
id int ,
email varchar(50));
describe table person1;
insert into person1 values
(1,"a@b.com"),
(2,"c@d.com"),
(3,"a@b.com");
select email, count(*) AS duplicate_count
from person1
group by email
having count(*) > 1;

-- Q3

use besant;
drop table world;
create table world (
name varchar(30),
continent varchar(30),
area int,
population int,
gdp bigint);
describe world;
insert into world values
("afghanistan","asia",652230,25500100,20343000000),
("albania","europe",28748,2831741,12960000000),
("algeria","africa",2381741,37100000,188681000000),
("andorra","europe", 468 ,78115,3712000000),
("angola","africa",1246700,20609294,100990000000);
select * from world;
select name,population,area
from world
where area >= 3000000 or population >=25000000;

-- Q4
use besant;
drop  table courses;
create table courses(
student varchar(1),
class varchar(30));
describe courses;
insert courses values 
("A","math"),
("B","english"),
("C","math"),
("D","biology"),
("E","math"),
("F","computer"),
("G","math"),
("H","math"),
("I","math");
select * from courses;
select class
from courses
group by class
having count(*) >=5;


-- Q5


CREATE TABLE SalesPerson (
    sales_id INT,
    name VARCHAR(30),
    salary INT,
    commission_rate INT,
    hire_date DATE
);
insert into salesperson values
(1,"john",100000,6,'2006-4-1'),
(2,"amy",12000,5,'2010-5-1'),
(3,"mark",65000,12,'2008-12-25'),
(4,"pam",25000,25,'2005-1-1'),
(5,"alex",5000,10,'2007-2-3');
CREATE TABLE Company (
    com_id INT,
    name VARCHAR(30),
    city VARCHAR(30)
);
insert into company values
(1,"RED","Boston"),
(2,"ORANGE","New York"),
(3,"YELLOW","Boston"),
(4,"GREEN","Austin");
CREATE TABLE Orders (
    order_id INT,
    order_date DATE,
    com_id INT,
    sales_id INT,
    amount int );
insert into orders values
(1,'2014-1-1',3,4,10000),
(2,'2014-1-2',14,5,5000),
(3,'2014-1-3',1,1,50000),
(4,'2014-1-4',1,4,25000);
SELECT DISTINCT s.name
FROM SalesPerson s
LEFT JOIN Orders o ON s.sales_id = o.sales_id
LEFT JOIN Company c ON o.com_id = c.com_id
WHERE  o.com_id is null or c.name <> 'RED';

-- Q6
use besant;
drop table new_table;
CREATE TABLE new_table (
    id INT,
    movie VARCHAR(255),
    description VARCHAR(255),
    rating float
);
INSERT INTO new_table VALUES 
(1, 'War', 'great 3D | fiction', 8.9),
(2, 'Science', 'boring', 8.5),
(3, 'Irish', 'Fantasy', 6.2),
(4, 'Ice Song',' NULL', 8.6),
(5, 'House Card', 'Interesting', 9.1);
use besant;
SELECT id, movie, description,rating
FROM new_table
WHERE id % 2 != 0 AND description != 'boring'
ORDER BY rating DESC;


-- Q7
use besant;
CREATE TABLE Salary (
    id INT,
    name VARCHAR(50),
    sex CHAR(1),
    salary INT
);
INSERT INTO Salary (id, name, sex, salary) VALUES
(1, 'A', 'm', 2500),
(2, 'B', 'f', 1500),
(3, 'C', 'm', 5500),
(4,'D','f',500);

UPDATE Salary
SET sex = CASE 
    WHEN sex = 'f' THEN 'm'
    WHEN sex = 'm' THEN 'f'
    ELSE sex
END ;
select * from salary;

-- q9
CREATE TABLE Product (
    product_id INT,
    product_name VARCHAR(50),
    unit_price INT
);
INSERT INTO Product (product_id, product_name, unit_price) VALUES
(1, 'S8', 1000),
(2, 'G4', 800),
(3, 'iPhone', 1400);
CREATE TABLE Sales (
    seller_id INT,
    product_id INT,
    buyer_id INT,
    sale_date DATE,
    quantity INT,
    price INT
);
INSERT INTO Sales (seller_id, product_id, buyer_id, sale_date, quantity, price) VALUES
(1, 1, 1, '2019-01-21', 2, 2000),
(1, 2, 1, '2019-02-17', 1, 800),
(2, 3, 2, '2019-05-13', 2, 2800);
SELECT p.product_id, p.product_name
FROM Product p
WHERE p.product_id NOT IN (
    SELECT DISTINCT s.product_id
    FROM Sales s
    WHERE s.sale_date >= '2019-04-01');

-- Q10
CREATE TABLE Activity (
    player_id INT,
    device_id INT,
    event_date DATE,
    games_played INT
);
INSERT INTO Activity (player_id, device_id, event_date, games_played) VALUES
(1, 2, '2016-03-01', 2),
(2, 3, '2017-06-25', 13),
(1, 3, '2016-03-02', 0),
(5, 6, '2016-05-02', 1),
(1, 1, '2018-07-03', 5 );
SELECT player_id, MIN(event_date) AS first_login
FROM Activity
GROUP BY player_id;