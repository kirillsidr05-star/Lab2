SELECT * FROM faculties 
WHERE EXTRACT(YEAR FROM foundation_date) < 2014 
AND activity LIKE '%физика%';

SELECT d.* 
FROM departments d
JOIN faculties f ON d.faculty_id = f.faculty_id
WHERE f.faculty_name = 'Математический' 
AND d.website IS NOT NULL;

SELECT d.* INTO new_departments
FROM departments d
JOIN faculties f ON d.faculty_id = f.faculty_id
WHERE f.faculty_name = 'Математический' 
AND d.website IS NOT NULL;

INSERT INTO new_departments 
SELECT * FROM departments 
WHERE department_name LIKE '%информатика%';

DROP TABLE IF EXISTS new_departments;

UPDATE new_departments 
SET is_graduating = FALSE 
WHERE department_id % 2 = 0;

DELETE FROM new_departments 
WHERE phone IS NULL;

SELECT f.faculty_name, COUNT(d.department_id) AS count_graduating
FROM departments d
JOIN faculties f ON d.faculty_id = f.faculty_id
WHERE d.is_graduating = TRUE
GROUP BY f.faculty_name;