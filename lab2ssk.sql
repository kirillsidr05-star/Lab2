Выбрать факультеты, основанные 10 лет назад, деятельность которых связана с исследованиями в области физики.
SELECT * FROM faculties 
WHERE EXTRACT(YEAR FROM foundation_date) < 2014 
AND activity LIKE '%физика%';

Выбрать все кафедры, входящие в состав математического факультета, у которых есть веб-сайт.
SELECT d.* 
FROM departments d
JOIN faculties f ON d.faculty_id = f.faculty_id
WHERE f.faculty_name = 'Математический' 
AND d.website IS NOT NULL;

Создать таблицу, содержащую данные 2 запроса с указанием, является ли кафедра выпускающей и номера телефона.
SELECT d.* INTO new_departments
FROM departments d
JOIN faculties f ON d.faculty_id = f.faculty_id
WHERE f.faculty_name = 'Математический' 
AND d.website IS NOT NULL;

Добавить в таблицу кафедры, в название которых входит слово информатика.
INSERT INTO new_departments 
SELECT * FROM departments 
WHERE department_name LIKE '%информатика%';

DROP TABLE IF EXISTS new_departments;

В созданной таблицен для всех кафедр с четными номерами убрать отметку выпускающей кафедры.
UPDATE new_departments 
SET is_graduating = FALSE 
WHERE department_id % 2 = 0;

Удалить из созданной таблицы все записи кафедр, у которых отсутствует номер телефона.
DELETE FROM new_departments 
WHERE phone IS NULL;

Посчитать сколько выпускающих кафедр находится на каждом факультете.
SELECT f.faculty_name, COUNT(d.department_id) AS count_graduating
FROM departments d
JOIN faculties f ON d.faculty_id = f.faculty_id
WHERE d.is_graduating = TRUE
GROUP BY f.faculty_name;