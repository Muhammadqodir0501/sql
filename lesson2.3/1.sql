---Найти сумму продаж по каждому региону
SELECT region, SUM(amount) AS total_sales
FROM sales
GROUP BY region;

-- Показать среднюю сумму продаж по регионам, где больше одной продажи
SELECT region, AVG(amount) AS avg_sales
FROM sales
GROUP BY region
HAVING COUNT(*) > 1;

-- Найти регион с максимальной суммой продаж
SELECT region, SUM(amount) AS total_sales
FROM sales
GROUP BY region
ORDER BY total_sales DESC
LIMIT 1;

-- Вывести общее количество продаж и сколько из них имеют ненулевую сумму
SELECT 
    COUNT(*) AS total_sales,
    COUNT(amount) AS non_null_sales
FROM sales;

-- Показать регионы, где продажи превышают среднюю по всем регионам
SELECT region, SUM(amount) AS total_sales
FROM sales
GROUP BY region
HAVING SUM(amount) > (
    SELECT AVG(amount) FROM sales
);
