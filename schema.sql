create database if not exists customer_retention;
use customer_retention;

create table if not exists customers (
    customer_id int primary key,
    customer_name varchar(100),
    city varchar(100)
);

create table if not exists orders (
    order_id int primary key,
    customer_id int,
    order_date date,
    amount decimal(10, 2),
    status varchar(20),

    foreign key (customer_id)
        references customers(customer_id)
);