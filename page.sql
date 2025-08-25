-- 1.
-- Employees(emp_id, full_name, salary, department_id, hire_date) və Departments(department_id, dept_name) cədvəlləri var.
-- Tap: 2020-ci ildən sonra işə qəbul olunmuş və maaşı 1500-dən çox olan işçilərin adını, maaşını və işlədiyi departamenti çıxart.
SELECT e.full_name, e.salary, d.dept_name
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
WHERE e.hire_date > '2020-01-01'
  AND e.salary > 1500;



-- 2.
-- Employees(emp_id, full_name, salary, department_id)
-- Tap: Hər departament üzrə orta maaşı hesabla və ən yüksək orta maaşı olan departamenti göstər.
SELECT d.dept_name, AVG(e.salary) AS avg_salary
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
GROUP BY d.dept_name
ORDER BY avg_salarDESC
LIMIT 1;

-- 3.
-- Employees(emp_id, full_name, salary, department_id) və Departments(department_id, dept_name)
-- Tap: Maaşı öz departamentinin orta maaşından yüksək olan işçilərin adını, maaşını və departament adını çıxart.
SELECT e.full_name, e.salary, d.dept_name
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM Employees e2
    WHERE e2.department_id = e.department_id
);

-- 4.
-- Employees(emp_id, full_name, salary, department_id, manager_id)
-- Tap: Manager-i olmayan (yəni rəhbəri olmayan) bütün işçiləri tap.
SELECT full_name, salary, department_id
FROM Employees
WHERE manager_id IS NULL;



-- 5.
-- Employees(emp_id, full_name, salary, department_id, hire_date)
-- Tap: Ən uzun müddətdir şirkətdə işləyən ilk 3 işçinin adını, işə başlama tarixini və maaşını göstər.
SELECT full_name, hire_date, salary
FROM Employees
ORDER BY hire_date ASC
LIMIT 3;

