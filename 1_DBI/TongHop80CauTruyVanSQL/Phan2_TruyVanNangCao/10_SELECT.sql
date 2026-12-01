-- 1
SELECT e.empSSN, e.empName, e.empSalary, e.depNum
FROM tblEmployee e
WHERE e.empSalary > (
	SELECT AVG(empSalary)
	FROM tblEmployee e2
	WHERE e2.depNum = e.depNum
);
-- 2
SELECT e.empSSN, e.empName
FROM tblEmployee e
WHERE NOT EXISTS (
	SELECT proNum
	FROM tblProject
	WHERE depNum = 5
	EXCEPT
	SELECT ProNum
	FROM tblWorksOn w
	WHERE w.empSSN = e.empSSN
);
-- 3
SELECT empName, empSalary, depNum
FROM (
	SELECT empName, empSalary, depNum,
			RANK() OVER (PARTITION BY depNum ORDER BY empSalary DESC) AS rk
	FROM tblEmployee
) T
WHERE rk <= 2;
-- 4
SELECT d.depName, e.empName AS ManagerName,
	(SELECT count(*) 
	FROM tblDependent dp
	WHERE dp.empSSN = e.empSSN) AS DependentCount
FROM tblDepartment d
JOIN tblEmployee e ON d.mgrSSN = e.empSSN
-- 5
SELECT p.proName, SUM(w.workHours) AS TotalHours
FROM tblProject p
JOIN tblWorksOn w ON p.proNum = w.proNum
GROUP BY p.proNum, p.proName
HAVING SUM(w.workHours) > 40;
-- 6
SELECT empSSN, empName
FROM tblEmployee
WHERE empSSN NOT IN (
	SELECT DISTINCT empSSN 
	FROM tblWorksOn);
-- 7
SELECT l.locName, SUM(e.empSalary) AS TotalSalaryCost
FROM tblLocation l JOIN tblProject p ON l.locNum = p.locNum JOIN tblWorksOn w ON p.proNum = w.proNum JOIN tblEmployee e ON w.empSSN = e.empSSN 
GROUP BY l.locName;
--8
SELECT e.empName AS Employee, e.empSalary, m.empName AS supervisor
FROM tblEmployee e JOIN tblEmployee m ON e.supervisorSSN = m.empSSN
WHERE e.empSalary>m.empSalary;
-- 9