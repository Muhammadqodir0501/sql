-- Таблица групп
INSERT INTO groups (group_id, group_name) VALUES
(1, 'Group A'),
(2, 'Group B'),
(3, 'Group C');

-- Таблица студентов
INSERT INTO students (student_id, full_name, age, group_id) VALUES
(1, 'Ali Karimov', 20, 1),
(2, 'Zarina Tursunova', 21, 2),
(3, 'Bekzod Rustamov', 22, 1),
(4, 'Alisher Saidov', 19, 3),
(5, 'Madina Yuldasheva', 20, 2);

-- Таблица предметов
INSERT INTO subjects (subject_id, subject_name) VALUES
(1, 'Math'),
(2, 'English'),
(3, 'Programming');

-- Таблица оценок
INSERT INTO grades (grade_id, student_id, subject_id, grade) VALUES
(1, 1, 1, 9),
(2, 1, 2, 8),
(3, 1, 3, 10),
(4, 2, 1, 7),
(5, 2, 2, 9),
(6, 3, 3, 8),
(7, 4, 1, 10),
(8, 5, 2, 9),
(9, 5, 3, 8);



--Подсчитайте количество студентов в университете
SELECT COUNT(*) AS total_students
FROM students;

--Найдите средний возраст студентов
SELECT AVG(age) AS avg_age
FROM students;

--Определите минимальный и максимальный возраст студентов
SELECT MIN(age) AS min_age, MAX(age) AS max_age
FROM students;

--Подсчитайте, сколько всего оценок выставлено
SELECT COUNT(*) AS total_grades
FROM grades;

--Подсчитайте, сколько студентов учится в каждой группе
SELECT g.group_name, COUNT(s.student_id) AS student_count
FROM groups g
LEFT JOIN students s ON g.group_id = s.group_id
GROUP BY g.group_name;

--Найдите средний возраст студентов по каждой группе
SELECT g.group_name, AVG(s.age) AS avg_age
FROM groups g
JOIN students s ON g.group_id = s.group_id
GROUP BY g.group_name;

--Определите средний балл по каждому предмету
SELECT sub.subject_name, AVG(g.grade) AS avg_grade
FROM subjects sub
JOIN grades g ON sub.subject_id = g.subject_id
GROUP BY sub.subject_name;

--Найдите количество студентов, у которых есть оценки по каждому предмету
SELECT COUNT(DISTINCT student_id) AS students_with_grades
FROM grades;

--Выведите только те группы, где учится больше 1 студента
SELECT g.group_name, COUNT(s.student_id) AS student_count
FROM groups g
JOIN students s ON g.group_id = s.group_id
GROUP BY g.group_name
HAVING COUNT(s.student_id) > 1;

--Покажите предметы, где средний балл выше 8
SELECT sub.subject_name, AVG(g.grade) AS avg_grade
FROM subjects sub
JOIN grades g ON sub.subject_id = g.subject_id
GROUP BY sub.subject_name
HAVING AVG(g.grade) > 8;

--Найдите студентов, у которых средний балл по всем предметам выше 8.5
SELECT s.full_name, AVG(g.grade) AS avg_grade
FROM students s
JOIN grades g ON s.student_id = g.student_id
GROUP BY s.full_name
HAVING AVG(g.grade) > 8.5;




