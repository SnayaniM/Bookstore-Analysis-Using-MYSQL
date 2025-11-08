use besant;
create table branch_table (
branch_id int auto_increment,
location varchar(30),
address varchar(200),
index (branch_id));
drop table branch_table; drop table emp_master;
describe  branch_table;
insert into branch_table values
(1,"chennai","16,abc road"),
(2,"coimbatore","20,15th block"),
(3,"mumbai","25,xyz road");
CREATE TABLE emp_master (
    emp_id INT,
    ename VARCHAR(30),
    jobdesc VARCHAR(30),
    salary INT,
    branch_id INT,
    CONSTRAINT fk_branch_id FOREIGN KEY (branch_id)
        REFERENCES branch_table(branch_id));
drop table emp_master;
alter table emp_master
drop constraint fk_branch_id;
describe  emp_master;
insert into emp_master values
(1,"Ram","Admin",100000,1),
(2,"Harini","Manager",2500000,2),
(3,"george","sales",2000000,3),
(4,"ramya","sales",1300000,4),
(5,"meena","hr",2000000,5),
(6,"Ashok","manager",3000000,6),
(7,"Abdul","HR",2000000,7),
(8,"Ramya","Engineer",1000000,8),
(9,"Raghu","CEO",8000000,9),
(10,"akshay","manager",2800000,10),
(11,"arvind","engineer",1000000,11),
(12,"jhon","admin",2200000,12);
select * from emp_master;
create table branche as
select distinct*from branch_table;
CREATE TABLE employee AS
SELECT DISTINCT * FROM emp_master;
DROP TABLE emp_master;
ALTER TABLE employee
RENAME TO emp_master;


select emp_master.emp_id,emp_master.ename,
emp_master.jobdesc,branch_table.branch_id
from emp_master 
cross join branch_table
on emp_master.branch_id=branch_table.branch_id 
order by emp_master.emp_id;
select * from branch_table;
select * from emp_master;


use besant;
Select * from EMP_Master
Where branch_id = (Select branch_id from branch_table
Where location = "Chennai");


Select * from EMP_Master
where Salary = (Select min(Salary) from EMP_Master);

Select branch_id,location
from branch_table
where exists(
select * from EMP_Master
where JobDesc = "Admin" AND branch_table.branch_Id = EMP_Master.branch_Id);


create or replace view emp_br
as
select emp_master.emp_id,emp_master.Ename,
emp_master.jobdesc,branch_table.location
from emp_master
inner join branch_table
on emp_master.branch_id=branch_table.branch_id
order by emp_master.emp_id;


Create Table EMP_Master(
EMP_ID INT, 
Ename VARCHAR(30),
JobDec VARCHAR(30),
Salary Int, 
Branch_ID Int, 
Constraint FK_branch_id Foreign Key(branch_id)
REFERENCES branch_table(branch_id));


