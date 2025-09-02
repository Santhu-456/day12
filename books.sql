create table books (
    id int primary key,
    title varchar(30),
    author varchar(30),
    price int
);

insert into books values
(1, 'indian polity', 'laximikanth', 450),
(2, 'tagore', 'xyz', 350),
(3, 'indian economy', 'ram', 600),
(4, 'indian history', 'raghu', 800),
(5, 'anthroplogy', 'james ', 250);

select * from books where price > 300;
update books set price = 800 where id = 1;  
delete from books where id = 4;
select author, count(*) as totalbookcount from books group by author;

create table customer_data (
  customerid int primary key,
  name varchar(100),
  city varchar(100)
);

create table order_data (
  orderid int primary key,
  customerid int,
  amount int,
  foreign key (customerid) references customer_data(customerid)
);

insert into customer_data values
(1, 'santhosh', 'hyd'),
(2, 'raghu', 'chennai'),
(3, 'ram', 'pune');

insert into order_data (orderid,customerid, amount) values
(101, 3, 250.00),
(102, 2, 450.00),
(103, 1, 150.00);

select customer_data.name, order_data.orderid,order_data.amount
from customer_data
inner join order_data on customer_data.customerid = order_data.customerid;


select customer_data.name, customer_data.city
from customer_data
left join order_data on customer_data.customerid = order_data.customerid
where order_data.orderid is null;

create view books_data as
select *
from books
where price < 500;

select * from books 
where price > (
  select avg(price)
  from books
);




