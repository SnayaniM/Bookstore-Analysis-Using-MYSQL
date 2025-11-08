use besant;
create table emp_master(
emp_id int,
ename varchar (30),
jobdesc varchar(30),
salary int);
drop table emp_master;
Describe Emp_master;
insert into emp_master values
(1,"Ram","Admin",100000),
(2,"Harini","Manager",2500000),
(3,"george","sales",2000000),
(4,"ramya","sales",1300000),
(5,"meena","hr",2000000),
(6,"Ashok","manager",3000000),
(7,"Abdul","HR",2000000),
(8,"Ramya","Engineer",1000000),
(9,"Raghu","CEO",8000000);
select *from emp_master;
select *from emp_master
where ename="george";
select *from emp_master
where ename <> "george";
select emp_id , ename from emp_master
where ename <> "george";
select *from emp_master
where jobdesc= 'sales' or jobdesc = 'sales''hr';
select *from emp_master
where salary > 2000000 and  jobdesc= "manager";
select *from emp_master
where jobdesc in ('sales','hr','manager');
select *from emp_master
where jobdesc like '_I%';
use besant;
delimiter //
create procedure getbranch ()
begin
select * from branch;
end //
delimiter ;

use besant;
delimiter $$
create procedure employeecnt ()
begin
declare total int default 0;
select count (emp_id)
into total
from emp_master;
select total;
end $$
delimiter ;
call employeecnt();
drop procedure employeecnt;
