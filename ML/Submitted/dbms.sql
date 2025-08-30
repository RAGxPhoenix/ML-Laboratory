CREATE TABLE DEPARTMENTS (
    DEPTNO INTEGER,
    DNAME VARCHAR(255),
    LOC VARCHAR(255)
);

-- Insert data into the DEPARTMENTS table
INSERT INTO DEPARTMENTS (DEPTNO, DNAME, LOC) VALUES
(10, 'Accounting', 'New York'),
(20, 'Research', 'Dallas'),
(30, 'Sales', 'Chicago'),
(40, 'Operations', 'Boston');

-- Create the EMPLOYEES table
CREATE TABLE EMPLOYEES (
    EMPNO INTEGER,
    ENAME VARCHAR(255),
    JOB CHAR(255),
    MGR INTEGER,
    HIREDATE DATE,
    SAL INTEGER,
    COMM INTEGER,
    DEPTNO INTEGER
);

-- Insert data into the EMPLOYEES table
INSERT INTO EMPLOYEES (EMPNO, ENAME, JOB, MGR, HIREDATE, SAL, COMM, DEPTNO) VALUES
(7369, 'Smith', 'Clerk', 7902, '1980-12-17', 800, NULL, 20),
(7499, 'Allen', 'Salesman', 7698, '1981-02-20', 1600, 300, 30),
(7521, 'Ward', 'Salesman', 7698, '1981-02-22', 1250, 500, 30),
(7566, 'Jones', 'Manager', 7839, '1981-04-02', 2975, NULL, 20),
(7698, 'Blake', 'Manager', 7839, '1981-05-01', 2850, NULL, 30),
(7782, 'Clark', 'Manager', 7839, '1981-06-09', 2450, NULL, 10),
(7789, 'Scott', 'Analyst', 7566, '1982-12-09', 3000, NULL, 20),
(7839, 'King', 'President', NULL, '1981-11-17', 5000, NULL, 10),
(7876, 'Adams', 'Clerk', 7788, '1983-01-12', 1100, NULL, 20),
(7902, 'Ford', 'Analyst', 7566, '1981-12-04', 3000, NULL, 20);

-- Queries 1-18 (Based on the initial request)

-- 1. List the names of analysts and salesmen.
SELECT ENAME FROM EMPLOYEES WHERE JOB = 'Analyst' OR JOB = 'Salesman';

-- 2. List details of employees who have joined before 30 Sep 81.
SELECT * FROM EMPLOYEES WHERE HIREDATE < '1981-09-30';

-- 3. List names of employees who are not managers.
SELECT ENAME FROM EMPLOYEES WHERE JOB <> 'Manager';

-- 4. List the names of employees whose employee numbers are 7369, 7521, 7839, 7934, 7788.
SELECT ENAME FROM EMPLOYEES WHERE EMPNO IN (7369, 7521, 7839, 7934, 7788);

-- 5. List employees not belonging to department 30, 40, or 10.
SELECT * FROM EMPLOYEES WHERE DEPTNO NOT IN (30, 40, 10);

-- 6. List employee names for those who have joined between 30 June and 31 Dec. '81.
SELECT ENAME FROM EMPLOYEES WHERE HIREDATE BETWEEN '1981-06-30' AND '1981-12-31';

-- 7. List the different designations in the company.
SELECT DISTINCT JOB FROM EMPLOYEES;

-- 8. List the names of employees who are not eligible for commission.
SELECT ENAME FROM EMPLOYEES WHERE COMM IS NULL;

-- 9. List the name and designation of the employee who does not report to anybody.
SELECT ENAME, JOB FROM EMPLOYEES WHERE MGR IS NULL;

-- 10. List the employees not assigned to any department.
SELECT * FROM EMPLOYEES WHERE DEPTNO IS NULL;

-- 11. List the employees who are eligible for commission.
SELECT * FROM EMPLOYEES WHERE COMM IS NOT NULL;

-- 12. List employee's whose names either start or end with "S".
SELECT ENAME FROM EMPLOYEES WHERE ENAME LIKE 'S%' OR ENAME LIKE '%S';

-- 13. List names of employees whose names have "i" as the second character.
SELECT ENAME FROM EMPLOYEES WHERE ENAME LIKE '_i%';

-- 14. List the number of employees working with the company.
SELECT COUNT(*) FROM EMPLOYEES;

-- 15. List the number of designations available in the EMP table.
SELECT COUNT(DISTINCT JOB) FROM EMPLOYEES;

-- 16. List the total salaries paid to the employees.
SELECT SUM(SAL) FROM EMPLOYEES;

-- 17. List the maximum, minimum and average salary in the company.
SELECT MAX(SAL), MIN(SAL), AVG(SAL) FROM EMPLOYEES;

-- 18. List the maximum salary paid to a salesman.
SELECT MAX(SAL) FROM EMPLOYEES WHERE JOB = 'Salesman';

-- Queries 1-12 (Based on Assignment4.pdf)

-- 1) List the number of employees and average salary for employees in department 20.
SELECT COUNT(*) AS "Number of Employees", AVG(SAL) AS "Average Salary" FROM EMPLOYEES WHERE DEPTNO = 20;

-- 2) List name, salary and PF amount of all employees. (PF is calculated as 10% of basic salary)
SELECT ENAME, SAL, SAL * 0.1 AS "PF Amount" FROM EMPLOYEES;

-- 3) List names of employees who are more than 2 years old in the company.
SELECT ENAME FROM EMPLOYEES WHERE HIREDATE < DATE('now', '-2 years');

-- 4) List the employee details in the ascending order of their basic salary.
SELECT * FROM EMPLOYEES ORDER BY SAL ASC;

-- 5) List the employee name and hire date in the descending order of the hire date.
SELECT ENAME, HIREDATE FROM EMPLOYEES ORDER BY HIREDATE DESC;

-- 6) List employee name, salary, PF, HRA, DA and gross; order the results in the ascending order of gross. HRA is 50% of the salary and DA is 30% of the salary.
SELECT ENAME, SAL, SAL * 0.1 AS PF, SAL * 0.5 AS HRA, SAL * 0.3 AS DA, SAL + SAL * 0.1 + SAL * 0.5 + SAL * 0.3 AS GROSS FROM EMPLOYEES ORDER BY GROSS ASC;

-- 7) List the department numbers and number of employees in each department.
SELECT DEPTNO, COUNT(*) AS "Number of Employees" FROM EMPLOYEES GROUP BY DEPTNO;

-- 8) List the department number and total salary payable in each department.
SELECT DEPTNO, SUM(SAL) AS "Total Salary" FROM EMPLOYEES GROUP BY DEPTNO;

-- 9) List the jobs and number of employees in each job. The result should be in the descending order of the number of employees.
SELECT JOB, COUNT(*) AS "Number of Employees" FROM EMPLOYEES GROUP BY JOB ORDER BY "Number of Employees" DESC;

-- 10) List the total salary, maximum and minimum salary and average salary of the employees job wise.
SELECT JOB, SUM(SAL) AS "Total Salary", MAX(SAL) AS "Maximum Salary", MIN(SAL) AS "Minimum Salary", AVG(SAL) AS "Average Salary" FROM EMPLOYEES GROUP BY JOB;

-- 11) List the total salary, maximum and minimum salary and average salary of the employees, for department 20.
SELECT SUM(SAL) AS "Total Salary", MAX(SAL) AS "Maximum Salary", MIN(SAL) AS "Minimum Salary", AVG(SAL) AS "Average Salary" FROM EMPLOYEES WHERE DEPTNO=20;

-- 12) List the total salary, maximum and minimum salary and average salary of the employees job wise, for department 20 and display only those rows having an average salary > 1000.
SELECT JOB, SUM(SAL) AS "Total Salary", MAX(SAL) AS "Maximum Salary", MIN(SAL) AS "Minimum Salary", AVG(SAL) AS "Average Salary" FROM EMPLOYEES WHERE DEPTNO = 20 GROUP BY JOB HAVING AVG(SAL) > 1000;

-- Join Statement (Please refer to the tables created as a part of Q1.)
-- List EMPNO, ENAME, DNAME, LOC

-- 1. Using Equi-join
SELECT EMPLOYEES.EMPNO, EMPLOYEES.ENAME, DEPARTMENTS.DNAME, DEPARTMENTS.LOC FROM EMPLOYEES JOIN DEPARTMENTS ON EMPLOYEES.DEPTNO = DEPARTMENTS.DEPTNO;

-- 2. Using Natural join
SELECT EMPLOYEES.EMPNO, EMPLOYEES.ENAME, DEPARTMENTS.DNAME, DEPARTMENTS.LOC FROM EMPLOYEES NATURAL JOIN DEPARTMENTS;

-- 3. Using left outer join
SELECT EMPLOYEES.EMPNO, EMPLOYEES.ENAME, DEPARTMENTS.DNAME, DEPARTMENTS.LOC FROM EMPLOYEES LEFT JOIN DEPARTMENTS ON EMPLOYEES.DEPTNO = DEPARTMENTS.DEPTNO;

-- 4. Using right outer join
SELECT EMPLOYEES.EMPNO, EMPLOYEES.ENAME, DEPARTMENTS.DNAME, DEPARTMENTS.LOC FROM EMPLOYEES RIGHT JOIN DEPARTMENTS ON EMPLOYEES.DEPTNO = DEPARTMENTS.DEPTNO;

-- 5. Using full outer join
SELECT EMPLOYEES.EMPNO, EMPLOYEES.ENAME, DEPARTMENTS.DNAME, DEPARTMENTS.LOC FROM EMPLOYEES FULL JOIN DEPARTMENTS ON EMPLOYEES.DEPTNO = DEPARTMENTS.DEPTNO;