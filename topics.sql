show databases;
use studentrecords;
create table student_data(
    id int primary key,
    name varchar(30),
    age int,
    grade varchar(30)
);

insert into student_data  values
(1, 'santhosh', 20, 'a++'),
(2, 'raghu', 22, 'b'),
(3, 'ram', 19, 'a'),
(4, 'raina', 21, 'b'),
(5, 'rahul', 23, 'b');

select * from student_data;


create table customers (
    id int primary key,
    name varchar(30),
    email varchar(30) unique
);
select * from customers;

insert into customers values
(1, 'santhosh', 'santhosh@gmail.com'),
(2, 'raghu', 'raghu@gmail.com'),
(3, 'ram', 'ram@gmail.com'),
(4, 'raina', 'raina@gmail.com'),
(5, 'rahul', 'rahul@gmail.com');

create table orders (
    id int primary key,
    amount int,
    customer_id int,
    foreign key (customer_id) references customers(id),
    check (amount > 0)
);

insert into orders values
(1, 450, 1),
(2, 350, 1),
(3, 600, 2);


select * from orders inner join customers on orders.customer_id = customers.id;
select * from customers left join orders on customers.id = orders.customer_id;
select * from orders right join customers on orders.customer_id = customers.id;
select * 
from customers 
left join orders 
on customers.id = orders.customer_id
union
select * 
from customers 
right join orders 
on customers.id = orders.customer_id;


select grade, count(*) as student_count
from student_data
group by grade
having count(*) > 1;


select name 
from student_data
where age > (select avg(age) from student_data);

select name,
    case 
        when grade = 'a' then 'excellent'
        when grade = 'b' then 'good'
        else 'average'
    end as performance
from student_data;


select name as studentname 
from student_data;

create view highgrades as
select name, grade 
from student_data
where grade = 'a';

select * from highgrades;


create index idx_name on student_data(name);

create table exampleorders (
    id int primary key,                       
    amount decimal(10,2) not null,            
    customer_id int,
    unique (id),                              
    foreign key (customer_id) references customers(id),  
    check (amount > 0)                        
);



