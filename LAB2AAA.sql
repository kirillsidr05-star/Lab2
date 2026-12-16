-- 1. Выбрать факультеты, основанные 10 лет назад, деятельность которых связана с исследованиями в области физики.
SELECT *
FROM faculties
WHERE foundation_date <= CURRENT_DATE - INTERVAL '10 years'
  AND activity LIKE '%физика%';

-- 2. Выбрать все кафедры, входящие в состав математического факультета, у которых есть веб-сайт.
SELECT d.*
FROM departments d
JOIN faculties f ON d.faculty_id = f.faculty_id
WHERE f.faculty_name = 'Математический'
  AND d.website IS NOT NULL;

-- 3. Создать таблицу, содержащую данные 2 запроса с указанием, является ли кафедра выпускающей и номера телефона.
DROP TABLE IF EXISTS new_departments;

SELECT
    d.department_id,
    d.department_name,
    d.faculty_id,
    d.website,
    d.is_graduating,
    d.phone
INTO new_departments
FROM departments d
JOIN faculties f ON d.faculty_id = f.faculty_id
WHERE f.faculty_name = 'Математический'
  AND d.website IS NOT NULL;

-- 4. Добавить в таблицу кафедры, в название которых входит слово информатика.
INSERT INTO new_departments (department_id, department_name, faculty_id, website, is_graduating, phone)
SELECT d.department_id, d.department_name, d.faculty_id, d.website, d.is_graduating, d.phone
FROM departments d
WHERE d.department_name ILIKE '%информатика%'
  AND NOT EXISTS (
      SELECT 1
      FROM new_departments nd
      WHERE nd.department_id = d.department_id
  );
SELECT * FROM new_departments;

-- 5. В созданной таблице для всех кафедр с четными номерами убрать отметку выпускающей кафедры.
UPDATE new_departments
SET is_graduating = FALSE
WHERE department_id % 2 = 0;

-- 6. Удалить из созданной таблицы все записи кафедр, у которых отсутствует номер телефона.
DELETE FROM new_departments
WHERE phone IS NULL;

-- 7. Посчитать, сколько выпускающих кафедр находится на каждом факультете.
SELECT f.faculty_id, f.faculty_name, COUNT(d.department_id) AS count_graduating
FROM departments d
JOIN faculties f ON d.faculty_id = f.faculty_id
WHERE d.is_graduating = TRUE
GROUP BY f.faculty_id, f.faculty_name;