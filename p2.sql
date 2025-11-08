use besant;
create table branch_table (
branch_id int auto_increment,
location varchar(30),
address varchar(200),
index (branch_id));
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
        REFERENCES branch_table(branch_id)
        ON DELETE SET NULL);
        drop table emp_master;
describe  emp_master;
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
CREATE TABLE empy_master (
    empy_id INT,
    emname VARCHAR(30),
    jobdesc VARCHAR(30),
    salary INT,
    branch_id INT,
    location varchar(30),
    address varchar(50),
    index (branch_id),
    CONSTRAINT fk_branch_id FOREIGN KEY (branch_id)
        REFERENCES emp_master(branch_id)
        ON DELETE CASCADE);
describe  branch_table;
insert into branch_table values
(1,"chennai","16,abc road"),
(2,"coimbatore","20,15th block"),
(3,"mumbai","25,xyz road");


DELETE FROM branch_table
WHERE branch_id = 2;

