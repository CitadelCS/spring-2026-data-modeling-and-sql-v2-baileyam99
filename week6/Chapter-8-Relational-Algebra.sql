-- A
SELECT e.fname, e.minit, e.lname
FROM employee e
         JOIN works_on w ON w.essn = e.ssn
         JOIN project p ON p.pnumber = w.pno
WHERE e.dno = 5
  AND p.pname = 'ProductX'
  AND w.hours > 10;

-- B
SELECT DISTINCT e.fname, e.minit, e.lname
FROM employee e
         JOIN dependent d ON d.essn = e.ssn
WHERE d.dependent_name = e.fname;

-- C
SELECT e.fname, e.minit, e.lname
FROM employee e
         JOIN employee s ON e.super_ssn = s.ssn
WHERE s.fname = 'Franklin'
  AND s.lname = 'Wong';

-- D
SELECT p.pname,
       SUM(w.hours) AS total_hours
FROM project p
         JOIN works_on w ON w.pno = p.pnumber
GROUP BY p.pname
ORDER BY p.pname;

-- E
SELECT e.fname, e.minit, e.lname
FROM employee e
         JOIN works_on w ON w.essn = e.ssn
GROUP BY e.ssn, e.fname, e.minit, e.lname
HAVING COUNT(DISTINCT w.pno) = (SELECT COUNT(*) FROM project);