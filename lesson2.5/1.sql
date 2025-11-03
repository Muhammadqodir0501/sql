-- 1.Вывести сотрудников с зарплатой выше средней по компании

select name, salary
from employees
where salary > (select avg(salary) from employees);


-- 2.Вывести продукты дороже среднего
select name, price
from products
where price > (select avg(price) from products);


-- 2.Вывести отделы, где есть хотя бы один сотрудник с зарплатой > 10 000
select distinct d.name
from departments d
join employees e on d.id = e.department_id
where e.salary > 10000;


-- 3.Вывести продукты, которые чаще всего встречаются в заказах
select p.name, count(oi.id) as order_count
from products p
join order_items oi on p.id = oi.product_id
group by p.id, p.name
order by order_count desc;


--4. Вывести для каждого клиента количество его заказов
select c.name, count(o.id) as orders_count
from customers c
left join orders o on c.id = o.customer_id
group by c.id, c.name;


--5. Вывести топ 3 отдела по средней зарплате
select d.name, avg(e.salary) as avg_salary
from departments d
join employees e on d.id = e.department_id
group by d.id, d.name
order by avg_salary desc
limit 3;


-- 6.Вывести клиентов без заказов
select c.name
from customers c
left join orders o on c.id = o.customer_id
where o.id is null;


-- СВывести сотрудников, зарабатывающих больше, чем любой из менеджеров.
select name, salary
from employees
where salary > (
    select max(salary) 
    from employees 
    where position = 'Manager'
);


-- Вывести отделы, где все сотрудники зарабатывают выше 5000.
select d.name
from departments d
where not exists (
    select 1 
    from employees e 
    where e.department_id = d.id and e.salary <= 5000
)
and exists (
    select 1 
    from employees e 
    where e.department_id = d.id
);