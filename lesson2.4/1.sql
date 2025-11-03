-- 1 Вывести employee.id, employee.name, department.name — сотрудники без отдела должны показать No Department.
select e.id, e.name, 
    coalesce(d.name, 'No Department') as department_name
from employees e
left join departments d on e.department_id = d.id;


-- 2. отрудники, у которых есть менеджер (показать имя сотрудника и имя менеджера).
select e.name as employee_name, m.name as manager_name
from employees e
join employees m on e.manager_id = m.id;


-- 3. Отделы без сотрудников
select d.id, d.name
from departments d  
left join employees e on d.id = e.department_id
where e.id is null;


-- 4 Все заказы с именем сотрудника и именем клиента — если employee или customer отсутствует, показывать No Employee / No Customer.
select o.id, o.order_date, o.amount,
    coalesce(e.name, 'No Employee') as employee_name,
    coalesce(c.name, 'No Customer') as customer_name
from orders o
left join employees e on o.employee_id = e.id
left join customers c on o.customer_id = c.id;


-- 5.Список заказов с товарами: для каждого заказа вывести order_id, product_name, quantity. Показать также заказы без позиций
select o.id as order_id, p.name as product_name, oi.quantity
from orders o
left join order_items oi on o.id = oi.order_id
left join products p on oi.product_id = p.id;


-- 6. Для каждого отдела — все заказы (через сотрудников этого отдела); включать отделы с нулём заказов.
select d.name as department_name, o.id as order_id, o.amount
from departments d
left join employees e on d.id = e.department_id
left join orders o on e.id = o.employee_id
order by d.name;


-- 7. Найти пары клиентов и продуктов, которые этот клиент никогда не покупал (т.е. построить Cartesian клиент×продукт и исключить реальные покупки).
select c.name as customer_name, p.name as product_name
from customers c
cross join products p
where not exists (
    select 1 
    from orders o
    join order_items oi on o.id = oi.order_id
    where o.customer_id = c.id and oi.product_id = p.id
);


-- 8.Показать, какие продукты никогда не продавались.
select p.id, p.name
from products p
left join order_items oi on p.id = oi.product_id
where oi.id is null;


-- 9. Для каждого менеджера — показать суммарную сумму заказов, оформленных его подчинёнными.
select m.name as manager_name, 
    sum(o.amount) as total_orders_amount
from employees m
join employees e on m.id = e.manager_id
left join orders o on e.id = o.employee_id
group by m.id, m.name;


-- 10.Общее количество заказов и суммарная выручка (amount).
select count(*) as total_orders, 
    sum(amount) as total_revenue
from orders;


-- 11.Средняя и максимальная зарплата по отделам.
select d.name, 
    avg(e.salary) as avg_salary,
    max(e.salary) as max_salary
from departments d
join employees e on d.id = e.department_id
group by d.id, d.name;


-- 12. Для каждого заказа — общее количество товаров (sum quantity) и уникальных позиций (count distinct product_id).
select o.id as order_id,
    sum(oi.quantity) as total_quantity,
    count(distinct oi.product_id) as unique_products
from orders o
left join order_items oi on o.id = oi.order_id
group by o.id;


-- 13. Топ-3 продукта по суммарной выручке (price*quantity).
select p.name, 
    sum(p.price * oi.quantity) as revenue
from products p
join order_items oi on p.id = oi.product_id
group by p.id, p.name
order by revenue desc
limit 3;


-- 14.Количество клиентов, у которых есть хотя бы один заказ.
select count(distinct customer_id) as customers_with_orders
from orders
where customer_id is not null;


-- 15. Для каждого отдела — количество сотрудников, средняя зарплата, суммарная сумма заказов (через сотрудников этого отдела)
select d.name,
    count(e.id) as employees_count,
    avg(e.salary) as avg_salary,
    sum(o.amount) as total_orders
from departments d
left join employees e on d.id = e.department_id
left join orders o on e.id = o.employee_id
group by d.id, d.name;


-- 16Найти клиентов, чья средняя сумма заказа выше средней по всем заказам.
select c.name, avg(o.amount) as avg_order_amount
from customers c
join orders o on c.id = o.customer_id
group by c.id, c.name
having avg(o.amount) > (select avg(amount) from orders);


-- 17. Сформировать полное имя сотрудника
select id, 
    name || ' ' || coalesce(position, '') as full_name
from employees;


-- 18. Вывести дату заказа в формате DD.MM.YYYY HH24:MI.
select id, 
    to_char(order_date, 'DD.MM.YYYY') as formatted_date
from orders;


-- 19. Найти заказы старше N дней (параметр)
select * 
from orders
where order_date < current_date - interval '30 days';


-- 20. Для таблицы employees: заменить NULL в salary на 0 в вычислениях и вывести salary + bonus (bonus = 10% для определённой позиции).
select name, position,
    coalesce(salary, 0) as salary,
    case 
        when position = 'Manager' then coalesce(salary, 0) * 0.10
        else 0
    end as bonus,
    coalesce(salary, 0) + 
    case 
        when position = 'Manager' then coalesce(salary, 0) * 0.10
        else 0
    end as total_salary
from employees;