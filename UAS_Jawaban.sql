-- =====================================================================
-- UAS Basis Data - SQL Review Challenge (Class C) - Jawaban Soal 1-5
-- Skema: HR (EMPLOYEES, DEPARTMENTS, JOBS, ...) dari SQL_Schema.sql
-- Jalankan dulu UAS_HR_schema.sql (atau SQL_Schema.sql) di APEX SQL Workshop
-- =====================================================================

-- Cek data awal (harus: 20 / 8 / 12)
SELECT (SELECT COUNT(*) FROM employees)   AS jml_employees,
       (SELECT COUNT(*) FROM departments) AS jml_departments,
       (SELECT COUNT(*) FROM jobs)        AS jml_jobs
FROM dual;

-- ---------------------------------------------------------------------
-- Soal 1: nama departemen dan biaya bulanan (total gaji)
-- ---------------------------------------------------------------------
SELECT d.department_name,
       SUM(e.salary) AS monthly_cost
FROM   departments d
JOIN   employees   e ON e.department_id = d.department_id
GROUP  BY d.department_name
ORDER  BY d.department_name;

-- ---------------------------------------------------------------------
-- Soal 2: seperti Soal 1, hanya biaya antara 15000 dan 31000, urut biaya
-- ---------------------------------------------------------------------
SELECT d.department_name,
       SUM(e.salary) AS monthly_cost
FROM   departments d
JOIN   employees   e ON e.department_id = d.department_id
GROUP  BY d.department_name
HAVING SUM(e.salary) BETWEEN 15000 AND 31000
ORDER  BY SUM(e.salary);

-- ---------------------------------------------------------------------
-- Soal 3: job tiap karyawan, rentang gaji job (min - max), dan gaji karyawan
-- ---------------------------------------------------------------------
SELECT e.employee_id,
       e.last_name,
       j.job_title,
       j.min_salary || ' - ' || j.max_salary AS salary_range,
       e.salary
FROM   employees e
JOIN   jobs      j ON j.job_id = e.job_id
ORDER  BY e.employee_id;

-- ---------------------------------------------------------------------
-- Soal 4: departemen, manager id, nama manager, rata-rata gaji (dibulatkan)
-- Manager departemen = DEPARTMENTS.MANAGER_ID -> EMPLOYEES.EMPLOYEE_ID
-- ---------------------------------------------------------------------
SELECT d.department_name,
       d.manager_id,
       m.last_name        AS manager_name,
       ROUND(AVG(e.salary)) AS avg_salary
FROM   departments d
JOIN   employees   e ON e.department_id = d.department_id
LEFT   JOIN employees m ON m.employee_id = d.manager_id
GROUP  BY d.department_name, d.manager_id, m.last_name
ORDER  BY d.department_name;

-- ---------------------------------------------------------------------
-- Soal 5: tree-walking mulai employee 100; posisi (LEVEL) 1 = top manager
-- ---------------------------------------------------------------------
SELECT LEVEL            AS position,
       last_name        AS employee_last_name,
       PRIOR last_name  AS manager_last_name
FROM   employees
START  WITH employee_id = 100
CONNECT BY PRIOR employee_id = manager_id
ORDER  SIBLINGS BY last_name;

-- Versi tampilan pohon (indentasi per level)
SELECT LEVEL AS position,
       LPAD(' ', 4 * (LEVEL - 1)) || last_name AS org_tree,
       PRIOR last_name AS manager_last_name
FROM   employees
START  WITH employee_id = 100
CONNECT BY PRIOR employee_id = manager_id
ORDER  SIBLINGS BY last_name;
