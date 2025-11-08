use besant;
create table intern(
intern_id int,
iname VARCHAR(30),
jobdesc VARCHAR(30),
salary int,
branch_id int);
drop table intern;
describe intern;
insert into intern values
(1,"Ram","Admin",100000,null),
(2,"Harini","Manager",2500000,null),
(3,"george","sales",2000000,null),
(4,"ramya","sales",1300000,null),
(5,"meena","hr",2000000,null),
(6,"Ashok","manager",3000000,null),
(7,"Abdul","HR",2000000,null),
(8,"Ramya","Engineer",1000000,null),
(9,"Raghu","CEO",8000000,null),
(10,"akshay","manager",2800000,null),
(11,"arvind","engineer",1000000,null),
(12,"jhon","admin",2200000,null);
select * from intern
order by jobdesc;