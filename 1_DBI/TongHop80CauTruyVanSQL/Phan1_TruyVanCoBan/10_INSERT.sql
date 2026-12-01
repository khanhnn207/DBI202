-- 1
INSERT INTO tblLocation(locName)
VALUES(N'TP Nha Trang');
-- 2
INSERT INTO tblDepartment (depNum, depName) 
VALUES (6, N'Phòng Marketing');
-- 3
INSERT INTO tblEmployee (empSSN, empName, empSalary, depNum, empSalary)
VALUES (99999999999, N'Nguyễn Văn A', 50000,6,'M');
-- 4
INSERT INTO tblProject (proNum, proName, locNum, depNum)
VALUES (6,N'ProjectF',1,6);
--5
