use customer_retention;

insert into customers (customer_id, customer_name, city)
values
(1, 'Amit', 'Ahmedabad'),
(2, 'Priya', 'Mumbai'),
(3, 'Rahul', 'Ahmedabad'),
(4, 'Neha', 'Pune'),
(5, 'Karan', 'Mumbai');

insert into orders (order_id, customer_id, order_date, amount, status)
values
(101, 1, '2026-01-05', 1000, 'Completed'),
(102, 1, '2026-02-10', 1500, 'Completed'),
(103, 1, '2026-03-15', 2000, 'Completed'),
(104, 2, '2026-01-12', 3000, 'Completed'),
(105, 2, '2026-02-18', 2500, 'Cancelled'),
(106, 2, '2026-03-20', 2000, 'Completed'),
(107, 3, '2026-01-08', 500, 'Completed'),
(108, 3, '2026-03-11', 700, 'Completed'),
(109, 4, '2026-02-14', 4000, 'Cancelled'),
(110, 5, '2026-01-20', 1000, 'Completed');