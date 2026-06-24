--ALTER TABLE Lectures
--ADD [DayofWeek] INT NOT NULL CHECK ([DayofWeek] BETWEEN 1 AND 7) DEFAULT 1

--SELECT COUNT(t.TeachersID)
--FROM Teachers t, Lectures l, GroupsLectures gl, Groups g, Departments d
--WHERE t.TeachersID = l.TeacherId
--AND l.Id = gl.LectureId
--AND gl.GroupId = g.GroupID
--AND g.DepartmentId = d.DepartmentsID
--AND d.Name = 'Department of Software Engineering';

--UPDATE Teachers SET [Name] = 'Dave' WHERE TeachersID = 1;
--UPDATE Teachers SET Surname = 'McQueen' WHERE TeachersID = 1;

--SELECT COUNT(l.Id)
--FROM Lectures l,Teachers t
--WHERE l.TeacherId = t.TeachersID AND t.[Name] = 'Dave' AND t.Surname = 'McQueen'

--UPDATE Lectures SET LectureRoom = 'D201' WHERE Id = 1;

--SELECT COUNT(Id)
--FROM Lectures L
--WHERE l.LectureRoom = 'D201'

--SELECT LectureRoom, COUNT(Id) AS LectureCount
--FROM Lectures
--GROUP BY LectureRoom;

--CREATE TABLE Students
--(
--	Id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
--	[Name] NVARCHAR(MAX) NOT NULL CHECK(LEN([Name]) > 0),
--	Rating INT NOT NULL CHECK(Rating BETWEEN 0 AND 5),
--	Surname NVARCHAR(MAX) NOT NULL CHECK(LEN(Surname) > 0)
--);

--INSERT INTO Students([Name], Rating, Surname)
--VALUES
--('Jack', 4, 'Paul'),
--('Willian', 3, 'Silence'),
--('El', 5, 'Capone')

--ALTER TABLE Students
--ADD GroupId INT NOT NULL DEFAULT 2
--CONSTRAINT FK_Students_Group FOREIGN KEY REFERENCES Groups(GroupID);

--UPDATE Teachers SET [Name] = 'Jack' WHERE TeachersID = 2;
--UPDATE Teachers SET Surname = 'Underhill' WHERE TeachersID = 2;

--UPDATE Students SET GroupId = 2 WHERE Id = 1;
--UPDATE Students SET GroupId = 3 WHERE Id = 2;
--UPDATE Students SET GroupId = 4 WHERE Id = 3;

--INSERT INTO GroupsLectures (GroupId, LectureId) VALUES (2, 1);

--SELECT COUNT(DISTINCT s.Id)
--FROM Students s, Groups g, GroupsLectures gl, Lectures l, Teachers t
--WHERE s.GroupId = g.GroupID
--AND g.GroupID = gl.GroupId
--AND gl.LectureId = l.Id
--AND l.TeacherId = t.TeachersID
--AND t.Name = 'Jack'
--AND t.Surname = 'Underhill';

--SELECT t.Name, t.Surname, COUNT(DISTINCT l.SubjectId) AS SubjectCount
--FROM Teachers t, Lectures l
--WHERE t.TeachersID = l.TeacherId
--GROUP BY t.TeachersID, t.Name, t.Surname;

--SELECT AVG(Financing)
--FROM Departments;