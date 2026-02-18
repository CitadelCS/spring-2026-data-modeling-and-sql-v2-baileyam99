-- Retrieve the birth date and address of the employee(s) whose name is ‘John B. Smith’.
SELECT bdate, address
FROM company.employee
WHERE fname = 'John'
  AND minit = 'B'
  AND lname = 'Smith';

-- Retrieve the name and address of all employees who work for the ‘Research’ department.
SELECT CONCAT_WS(', ', e.fname, e.lname) AS "Full Name", e.address
FROM company.employee e
         LEFT JOIN company.department d
                   ON e.dno = d.dnumber
WHERE dname = 'Research';

-- For every project located in ‘Stafford’, list the project number, the controlling department number, and the department manager’s last name, address, and birth date.
SELECT p.pnumber, d.dnumber, CONCAT_WS(', ', e.fname, e.lname) AS "Full Name", e.address, e.bdate
FROM company.employee e,
     company.department d,
     company.project p
WHERE e.ssn = d.mgr_ssn
  AND p.dnum = d.dnumber
  AND p.plocation = 'Stafford';

-- For each employee, retrieve the employee’s first and last name and the first and last name of his or her immediate supervisor.
SELECT CONCAT_WS(', ', e.fname, e.lname) AS "Employee Name", CONCAT_WS(', ', s.fname, s.lname) AS "Supervisor Name"
FROM company.employee e
left join company.employee s on e.super_ssn = s.ssn;

-- Make a list of all project numbers for projects that involve an employee whose last name is ‘Smith’, either as a worker or as a manager of the department that controls the project.
SELECT p.pnumber, 'manager' AS type
FROM company.employee e,
     company.project p,
     company.department d
WHERE p.dnum = d.dnumber
  AND d.mgr_ssn = e.ssn
  AND e.lname = 'Smith'
union
SELECT p.pnumber, 'employee' AS type
FROM company.employee e,
     company.project p,
     company.works_on w
WHERE w.essn = e.ssn
  AND w.pno = p.pnumber
  AND lname = 'Smith';

-- Retrieve all employees whose address is in Houston, Texas.
SELECT * FROM company.employee WHERE address like '%Houston TX%';

-- Show the resulting salaries if every employee working on the ‘ProductX’ project is given a 10% raise.
SELECT CONCAT_WS(', ', e.fname, e.lname) AS "Full Name", e.salary, e.salary * 1.1 AS raisedSalary
    FROM company.employee e, company.works_on w, company.project p
WHERE w.essn = e.ssn AND w.pno = p.pnumber AND p.pname = 'ProductX';

-- Retrieve the names of all employees who do not have supervisors.
SELECT *
    FROM company.employee e
WHERE e.super_ssn IS NULL;
