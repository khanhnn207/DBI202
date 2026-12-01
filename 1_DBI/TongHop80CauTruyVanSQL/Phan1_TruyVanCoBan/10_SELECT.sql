x-- 1
SELECT *
FROM tblEmployee
-- 2
SELECT empName, empSalary
FROM tblEmployee
WHERE empSex = 'F';
-- 3
SELECT depName, mgrSSN
FROM tblDepartment;
-- 4
SELECT depNum, SUM(empSalary) 
AS TotalSalary
FROM tblEmployee
GROUP BY depNum;
-- 5
SELECT e.empName, d.depName
FROM tblEmployee e JOIN tblDepartment d ON e.depNum = d.depNum;
-- 6
SELECT p.proName 
FROM tblProject p JOIN tblLocation l ON p.locNum = l.locNum 
WHERE l.locName = N'TP Hồ Chí Minh';
--7
SELECT empSSN, COUNT(*) AS DepentdentCount
FROM tblDependent
GROUP BY empSSN;
-- 8
 SELECT TOP 1 empName, empSalary
 FROM tblEmployee
 ORDER BY empSalary DESC;
 -- 9
 SELECT empSSN
 FROM tblWorksOn
 WHERE proNum=1 AND workHours > 20;
 -- 10
 SELECT l.locName
 FROM tblLocation l JOIN tblDepLocation dl ON l.locNum = dl.locNum 
 WHERE dl.depNum=1;
