-- Напишите INSERT для заполнения таблицы
INSERT INTO students (first_name, last_name, birth_date, email, group_id) VALUES
('Ali', 'Karimov', '2003-05-10', 'ali.karimov@gmail.com', 1),
('Alisher', 'Rustamov', '2002-09-15', 'alisher.rustamov@gmail.com', 1),
('Ali', 'Karimov', '2003-05-10', 'ali.karimov2gmail.com', 1),
('Zarina', 'Tursunova', '2004-01-22', 'zarina.tursunova@gmail.com', 2),
('Ali', 'Karimov', '2003-05-10', 'ali.karimov3@gmail.com', 3);

-- Найти дубликаты по имени и фамилии студента
SELECT first_name, last_name, COUNT(*) AS count
FROM students
GROUP BY first_name, last_name
HAVING COUNT(*) > 1;

-- Удалить дубликаты, оставить только первую запись
DELETE FROM students
WHERE student_id NOT IN (
    SELECT MIN(student_id)
    FROM students
    GROUP BY first_name, last_name
);

