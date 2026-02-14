create table customers (
    customer_id INT primary key,
    customer_name varchar(50),
    city varchar(50),
    signup_date DATE
);

create table orders (
    order_id int primary key,
    customer_id int,
    order_date DATE,
    amount DECIMAL(10,2),
    foreign key (customer_id) references customers(customer_id)
);

create table products (
    product_id int primary key,
    product_name varchar(50),
    category varchar(50),
    price decimal(10,2)
);

create table order_items (
    order_id int,
    product_id int,
    quantity int,
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

insert into customers values
                          (1,'Ram','Ayodhya','2026-01-10'),
                          (2,'Krishna','Dwaraka','2026-01-14'),
                          (3,'Vishnu','Thanjavur','2026-01-20'),
                          (4,'Meenakshi','Madurai','2026-01-21'),
                          (5,'Shiva','Varanasi','2026-01-25');

insert into orders values
                       (101,1,'2026-02-05',120),
                       (102,2,'2026-02-08',260),
                       (103,3,'2026-02-09',360),
                       (104,1,'2026-02-10',480),
                       (105,2,'2026-02-01',580),
                       (106,3,'2026-02-02',970);

insert into products values
                         (1,'Laptop','Electronics',2000),
                         (2,'Table','Furniture',200),
                         (3,'Phone','Electronics',800),
                         (4,'Chair','Furniture',300),
                         (5,'Desk','Furniture',600);

insert into order_items values
                            (101,1,2),
                            (103,3,1),
                            (106,4,2),
                            (105,2,2),
                            (104,5,1),
                            (102,1,1);

select * from customers;

select count(*) from customers;

select * from customers where lower(city) = 'ayodhya';

select * from customers where city ilike 'ayodhya';

select * from customers where city like 'Ayodhya';

select count(*), customer_id from orders group by customer_id order by customer_id;

create type gender AS ENUM('male', 'female');

create table employee (
    emp_id int primary key,
    emp_name varchar(50),
    emp_gender gender,
    emp_department varchar(50),
    emp_salary decimal(10,2)
);

insert into employee values
                         (1,'Anand','male','IT',25000),
                         (2,'Sudheer','male','IT',30000),
                         (3,'Hema','female','HR',35000),
                         (4,'Divya','female','Operations',87000),
                         (5,'Megha','female','HR',34000),
                         (6,'Sumedha','female','IT',40000),
                         (7,'Vinod','male','HR',50000),
                         (8,'Gireesh','male','Operations',40000),
                         (9,'Venkat','male','HR',70000),
                         (10,'Naresh','male','Operations',90000);

select distinct emp_salary from employee order by emp_salary DESC limit 1 offset 2;

update employee SET emp_salary = 90000 where emp_id = 4;

select * from employee;

SELECT emp_name, emp_salary
FROM (
    SELECT emp_name, emp_salary,
           DENSE_RANK() OVER (ORDER BY emp_salary DESC) AS rnk
    FROM employee
) ranked
WHERE rnk = 3;

SELECT emp_name, emp_salary
FROM employee
WHERE emp_salary = (
    SELECT DISTINCT emp_salary
    FROM employee
    ORDER BY emp_salary DESC
    LIMIT 1 OFFSET 2
);

-- Replace :n with the desired rank
SELECT emp_name, emp_salary
FROM (
    SELECT emp_name, emp_salary,
           DENSE_RANK() OVER (ORDER BY emp_salary DESC) AS rnk
    FROM employee
) ranked
WHERE rnk = :n;

WITH ranked_salaries AS (
    SELECT emp_name, emp_salary,
           DENSE_RANK() OVER (ORDER BY emp_salary DESC) AS rnk
    FROM employee
)
SELECT emp_name, emp_salary
FROM ranked_salaries
WHERE rnk = :n;

with ranked_salaries AS (
    select emp_name, emp_salary, dense_rank() over (order by emp_salary desc) as rnk
    from employee
)
select emp_name, emp_salary
from ranked_salaries
where rnk <= :n
order by rnk, emp_name;


WITH ranked_salaries AS (
    SELECT emp_name, emp_salary,
           DENSE_RANK() OVER (ORDER BY emp_salary DESC) AS rnk,
           ROW_NUMBER() OVER (PARTITION BY emp_salary ORDER BY emp_name) AS row_num
    FROM employee
)
SELECT emp_name, emp_salary, rnk
FROM ranked_salaries
WHERE rnk <= :N
  AND row_num = 1
ORDER BY rnk;

