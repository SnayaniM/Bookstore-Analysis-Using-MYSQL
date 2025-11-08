use besant ;
create table branch_table (
branch_id int auto_increment,
location varchar(30),
address varchar(200),
index (branch_id));
drop table  branch_table;
describe  branch_table;
insert into branch_table values
(1,"chennai","16,abc road"),
(2,"coimbatore","20,15th block"),
(3,"mumbai","25,xyz road");

create table emp_master(
emp_id int,
ename VARCHAR(30),
jobdesc VARCHAR(30),
salary int,
branch_id int,
constraint fk_branch_id foreign key (branch_id)
references branch_table(branch_id));
describe emp_master;
insert into emp_master values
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
drop table emp_master;

delete from branch_table
where branch_id=2;
select * from branch_table;
select * from emp_master;
alter table emp_master
drop foreign key fk_branch_id;
