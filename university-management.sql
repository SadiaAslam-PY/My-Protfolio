CREATE DATABASE UNIVERSITY_MANAGEMENT;
USE UNIVERSITY_MANAGEMENT;
CREATE TABLE Department (
    DepartmentID VARCHAR(10) PRIMARY KEY,
    DeptName VARCHAR(50),
    HeadOfDepartment VARCHAR(50),
    OfficeLocation VARCHAR(100),
    Phone VARCHAR(15),
    Email VARCHAR(50)
);
INSERT INTO Department VALUES
('1', 'Computer Science', 'Dr. Ali Khan', 'CS Block, 1st Floor', '051-1111111', 'cs@university.edu.pk'),
('2', 'Electrical Engineering', 'Dr. Saima Ahmed', 'EE Block, 2nd Floor', '051-2222222', 'ee@university.edu.pk'),
('3', 'Business Administration', 'Dr. Farhan Malik', 'BBA Block, Ground Floor', '051-3333333', 'bba@university.edu.pk'),
('4', 'Mathematics', 'Dr. Hina Shahid', 'Math Block, 1st Floor', '051-4444444', 'math@university.edu.pk'),
('5', 'Physics', 'Dr. Omar Farooq', 'Physics Block, 2nd Floor', '051-5555555', 'physics@university.edu.pk'),
('6', 'Chemistry', 'Dr. Yasmin Akhtar', 'Chemistry Block, 1st Floor', '051-6666666', 'chem@university.edu.pk'),
('7', 'Economics', 'Dr. Bilal Haider', 'Economics Block, Ground Floor', '051-7777777', 'econ@university.edu.pk'),
('8', 'Psychology', 'Dr. Sara Javed', 'Psychology Block, 3rd Floor', '051-8888888', 'psych@university.edu.pk'),
('9', 'English Literature', 'Dr. Nadeem Aslam', 'English Block, 2nd Floor', '051-9999999', 'english@university.edu.pk'),
('10', 'Islamic Studies', 'Dr. Usman Siddiqui', 'Islamic Studies Block, Ground Floor', '051-0000000', 'islamic@university.edu.pk');
CREATE TABLE Student (
    StudentID VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(50),
    Gender VARCHAR(10),
    DOB VARCHAR(12),
    Email VARCHAR(50),
    Phone VARCHAR(15),
    DepartmentID VARCHAR(10),
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);
INSERT INTO Student VALUES
('1', 'Ahmed Khan', 'Male', '2000-05-15', 'ahmed.khan@student.edu.pk', '0300-1111111', '1'),
('2', 'Fatima Ali', 'Female', '2001-02-20', 'fatima.ali@student.edu.pk', '0300-2222222', '1'),
('3', 'Bilal Ahmed', 'Male', '1999-11-10', 'bilal.ahmed@student.edu.pk', '0300-3333333', '2'),
('4', 'Sana Malik', 'Female', '2000-07-25', 'sana.malik@student.edu.pk', '0300-4444444', '2'),
('5', 'Usman Khan', 'Male', '2001-03-18', 'usman.khan@student.edu.pk', '0300-5555555', '3'),
('6', 'Ayesha Siddiqui', 'Female', '2000-09-12', 'ayesha.siddiqui@student.edu.pk', '0300-6666666', '3'),
('7', 'Haris Mahmood', 'Male', '1999-12-05', 'haris.mahmood@student.edu.pk', '0300-7777777', '4'),
('8', 'Zainab Akhtar', 'Female', '2001-01-30', 'zainab.akhtar@student.edu.pk', '0300-8888888', '5'),
('9', 'Omar Farooq', 'Male', '2000-08-22', 'omar.farooq@student.edu.pk', '0300-9999999', '6'),
('10', 'Hina Shahid', 'Female', '1999-04-17', 'hina.shahid@student.edu.pk', '0300-0000000', '7');
CREATEstudentfaculty TABLE Faculty (
    FacultyID VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    Phone VARCHAR(15),
    Qualification VARCHAR(50),
    Designation VARCHAR(50),
    DepartmentID VARCHAR(10),
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);
INSERT INTO Faculty VALUES
('1', 'Dr. Ali Raza', 'ali.raza@faculty.edu.pk', '0333-1111111', 'PhD Computer Science', 'Professor', '1'),
('2', 'Dr. Saima Khan', 'saima.khan@faculty.edu.pk', '0333-2222222', 'PhD Electrical Engineering', 'Associate Professor', '2'),
('3', 'Dr. Farhan Ahmed', 'farhan.ahmed@faculty.edu.pk', '0333-3333333', 'PhD Business Administration', 'Professor', '3'),
('4', 'Dr. Hina Malik', 'hina.malik@faculty.edu.pk', '0333-4444444', 'PhD Mathematics', 'Assistant Professor', '4'),
('5', 'Dr. Omar Shahid', 'omar.shahid@faculty.edu.pk', '0333-5555555', 'PhD Physics', 'Associate Professor', '5'),
('6', 'Dr. Yasmin Akram', 'yasmin.akram@faculty.edu.pk', '0333-6666666', 'PhD Chemistry', 'Professor', '6'),
('7', 'Dr. Bilal Khan', 'bilal.khan@faculty.edu.pk', '0333-7777777', 'PhD Economics', 'Assistant Professor', '7'),
('8', 'Dr. Sara Ahmed', 'sara.ahmed@faculty.edu.pk', '0333-8888888', 'PhD Psychology', 'Associate Professor', '8'),
('9', 'Dr. Nadeem Siddiqui', 'nadeem.siddiqui@faculty.edu.pk', '0333-9999999', 'PhD English Literature', 'Professor', '9'),
('10', 'Dr. Usman Farooq', 'usman.farooq@faculty.edu.pk', '0333-0000000', 'PhD Islamic Studies', 'Assistant Professor', '10');
CREATE TABLE Course (
    CourseID VARCHAR(10) PRIMARY KEY,
    CourseName VARCHAR(100),
    CreditHours INT,
    CourseCode VARCHAR(10),
    SemesterOffered VARCHAR(20),
    DepartmentID VARCHAR(10),
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);

INSERT INTO Course VALUES
('1', 'Introduction to Programming', 3, 'CS101', 'Fall', '1'),
('2', 'Data Structures', 3, 'CS201', 'Spring', '1'),
('3', 'Database Systems', 3, 'CS301', 'Fall', '1'),
('4', 'Circuit Analysis', 4, 'EE101', 'Spring', '2'),
('5', 'Digital Logic Design', 3, 'EE201', 'Fall', '2'),
('6', 'Principles of Management', 3, 'BA101', 'Spring', '3'),
('7', 'Financial Accounting', 3, 'BA201', 'Fall', '3'),
('8', 'Calculus I', 3, 'MATH101', 'Spring', '4'),
('9', 'Linear Algebra', 3, 'MATH201', 'Fall', '4'),
('10', 'Classical Mechanics', 3, 'PHY101', 'Spring', '5');
CREATE TABLE Classroom (
    RoomID VARCHAR(10) PRIMARY KEY,
    BuildingName VARCHAR(50),
    FloorNumber INT,
    Capacity INT,
    Type VARCHAR(30),
    HasProjector VARCHAR(10),
    DepartmentID VARCHAR(10),
    FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);
INSERT INTO Classroom VALUES
('1', 'Main Building', 1, 50, 'Lecture Room', TRUE, '1'),
('2', 'Main Building', 1, 30, 'Lab', TRUE, '1'),
('3', 'Engineering Block', 2, 40, 'Lecture Room', FALSE, '2'),
('4', 'Engineering Block', 2, 25, 'Lab', TRUE, '2'),
('5', 'Business Block', 1, 60, 'Lecture Room', TRUE, '3'),
('6', 'Science Block', 3, 45, 'Lecture Room', TRUE, '4'),
('7', 'Science Block', 3, 20, 'Lab', FALSE, '5'),
('8', 'Science Block', 3, 20, 'Lab', TRUE, '6'),
('9', 'Arts Block', 2, 35, 'Lecture Room', FALSE, '9'),
('10', 'Arts Block', 2, 50, 'Lecture Room', TRUE, '10');
CREATE TABLE Semester (
    SemesterID VARCHAR(10) PRIMARY KEY,
    Term VARCHAR(20),
    Year INT,
    StartDate VARCHAR(20),
    EndDate VARCHAR(20),
    RegistrationDeadline  VARCHAR(20)
);
INSERT INTO Semester VALUES
('1', 'Fall', 2023, '2023-09-01', '2023-12-31', '2023-08-15'),
('2', 'Spring', 2024, '2024-02-01', '2024-05-31', '2024-01-15'),
('3', 'Summer', 2024, '2024-06-01', '2024-07-31', '2024-05-15'),
('4', 'Fall', 2024, '2024-09-01', '2024-12-31', '2024-08-15'),
('5', 'Spring', 2025, '2025-02-01', '2025-05-31', '2025-01-15'),
('6', 'Summer', 2025, '2025-06-01', '2025-07-31', '2025-05-15'),
('7', 'Fall', 2025, '2025-09-01', '2025-12-31', '2025-08-15'),
('8', 'Spring', 2026, '2026-02-01', '2026-05-31', '2026-01-15'),
('9', 'Summer', 2026, '2026-06-01', '2026-07-31', '2026-05-15'),
('10', 'Fall', 2026, '2026-09-01', '2026-12-31', '2026-08-15');
CREATE TABLE Enrollment (
    EnrollmentID VARCHAR(10) PRIMARY KEY,
    StudentID VARCHAR(10),
    CourseID VARCHAR(10),
    Semester VARCHAR(20),
    EnrollmentDate VARCHAR(20),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);
INSERT INTO Enrollment VALUES
('1', '1', '1', '1', '2023-08-10'),
('2', '1', '2', '2', '2024-01-10'),
('3', '2', '1', '1', '2023-08-11'),
('4', '2', '3', '3', '2024-05-12'),
('5', '3', '4', '1', '2023-08-09'),
('6', '3', '5', '2', '2024-01-11'),
('7', '4', '4', '1', '2023-08-12'),
('8', '4', '5', '3', '2024-05-10'),
('9', '5', '6', '1', '2023-08-08'),
('10', '5', '7', '2', '2024-01-09');
CREATE TABLE Schedule (
    ScheduleID VARCHAR(10) PRIMARY KEY,
    CourseID VARCHAR(10),
    FacultyID VARCHAR(10),
    RoomID VARCHAR(10),
    TimeSlot VARCHAR(20),
    Semester VARCHAR(20),
    Day VARCHAR(10),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    FOREIGN KEY (FacultyID) REFERENCES Faculty(FacultyID),
    FOREIGN KEY (RoomID) REFERENCES Classroom(RoomID)
);
INSERT INTO Schedule VALUES
('1', '1', '1', '1', '09:00-10:30', '1', 'Monday'),
('2', '1', '1', '1', '09:00-10:30', '1', 'Wednesday'),
('3', '2', '1', '2', '11:00-12:30', '2', 'Tuesday'),
('4', '2', '1', '2', '11:00-12:30', '2', 'Thursday'),
('5', '3', '1', '1', '14:00-15:30', '3', 'Monday'),
('6', '4', '2', '3', '10:00-11:30', '1', 'Tuesday'),
('7', '4', '2', '3', '10:00-11:30', '1', 'Friday'),
('8', '5', '2', '4', '13:00-14:30', '2', 'Wednesday'),
('9', '6', '3', '5', '09:00-10:30', '1', 'Thursday'),
('10', '7', '3', '5', '11:00-12:30', '2', 'Monday');
CREATE TABLE Result (
    ResultID VARCHAR(10) PRIMARY KEY,
    StudentID VARCHAR(10),
    CourseID VARCHAR(10),
    SemesterID VARCHAR(10),
    Marks INT,
    Remarks VARCHAR(100),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    FOREIGN KEY (SemesterID) REFERENCES Semester(SemesterID)
);
INSERT INTO Result VALUES
('1', '1', '1', '1', 85, 'Excellent performance'),
('2', '2', '1', '1', 78, 'Good performance'),
('3', '3', '4', '1', 92, 'Outstanding performance'),
('4', '4', '4', '1', 65, 'Satisfactory performance'),
('5', '5', '6', '1', 70, 'Good performance'),
('6', '1', '2', '2', 88, 'Excellent performance'),
('7', '2', '3', '3', 75, 'Good performance'),
('8', '3', '5', '2', 80, 'Very good performance'),
('9', '4', '5', '3', 72, 'Good performance'),
('10', '5', '7', '2', 68, 'Satisfactory performance');
CREATE TABLE Admin (
    AdminID VARCHAR(10) PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    Phone VARCHAR(15),
    Role VARCHAR(30),
    Username VARCHAR(20),
    Password VARCHAR(20)
);
INSERT INTO Admin VALUES
('1', 'Admin Khan', 'admin.khan@university.edu.pk', '0345-1111111', 'Super Admin', 'admin1', 'REDACTED'),
('2', 'Admin Ahmed', 'admin.ahmed@university.edu.pk', '0345-2222222', 'Registrar', 'admin2', 'REDACTED'),
('3', 'Admin Malik', 'admin.malik@university.edu.pk', '0345-3333333', 'Admissions', 'admin3', 'REDACTED'),
('4', 'Admin Shahid', 'admin.shahid@university.edu.pk', '0345-4444444', 'Examinations', 'admin4', 'REDACTED'),
('5', 'Admin Siddiqui', 'admin.siddiqui@university.edu.pk', '0345-5555555', 'Finance', 'admin5', 'REDACTED'),
('6', 'Admin Akhtar', 'admin.akhtar@university.edu.pk', '0345-6666666', 'HR', 'admin6', 'REDACTED'),
('7', 'Admin Farooq', 'admin.farooq@university.edu.pk', '0345-7777777', 'IT', 'admin7', 'REDACTED'),
('8', 'Admin Javed', 'admin.javed@university.edu.pk', '0345-8888888', 'Library', 'admin8', 'REDACTED'),
('9', 'Admin Raza', 'admin.raza@university.edu.pk', '0345-9999999', 'Facilities', 'admin9', 'REDACTED'),
('10', 'Admin Aslam', 'admin.aslam@university.edu.pk', '0345-0000000', 'Student Affairs', 'admin10', 'REDACTED');

SELECT DepartmentID, COUNT(*) AS TotalRoomsWithProjector
FROM Classroom
WHERE HasProjector = TRUE
GROUP BY DepartmentID
HAVING COUNT(*) > 1;
SELECT DepartmentID, COUNT(*) AS TotalRooms
FROM Classroom
WHERE Capacity > 40 OR NOT Capacity = 1
GROUP BY DepartmentID
HAVING COUNT(*) > 0;
SELECT SemesterOffered, COUNT(*) AS CourseCount
FROM Course
WHERE NOT SemesterOffered = 'Summer'
GROUP BY SemesterOffered
HAVING COUNT(*) > 1;
SELECT 
    Student.StudentID,
    Student.Name AS StudentName,
    Department.DeptName,
    Course.CourseName,
    Faculty.Name AS FacultyName
FROM Enrollment
INNER JOIN Student ON Enrollment.StudentID = Student.StudentID
INNER JOIN Course ON Enrollment.CourseID = Course.CourseID
INNER JOIN Department ON Student.DepartmentID = Department.DepartmentID
INNER JOIN Faculty ON Course.DepartmentID = Faculty.DepartmentID;
SELECT 
    Student.StudentID,
    Student.Name AS StudentName,
    Course.CourseName,
    Faculty.Name AS FacultyName,
    Department.DeptName
FROM Student
LEFT JOIN Enrollment ON Student.StudentID = Enrollment.StudentID
LEFT JOIN Course ON Enrollment.CourseID = Course.CourseID
LEFT JOIN Faculty ON Course.DepartmentID = Faculty.DepartmentID
LEFT JOIN Department ON Student.DepartmentID = Department.DepartmentID;
SELECT 
    Course.CourseID,
    Course.CourseName,
    Student.Name AS StudentName,
    Faculty.Name AS FacultyName,
    Department.DeptName
FROM Enrollment
RIGHT JOIN Student ON Enrollment.StudentID = Student.StudentID
RIGHT JOIN Course ON Enrollment.CourseID = Course.CourseID
LEFT JOIN Faculty ON Course.DepartmentID = Faculty.DepartmentID
LEFT JOIN Department ON Course.DepartmentID = Department.DepartmentID;
SELECT Name,
    StudentID
FROM Student
WHERE StudentID IN (
    SELECT StudentID 
    FROM Result 
    WHERE Marks > (
        SELECT AVG(Marks) 
        FROM Result
    )
);
SELECT 
    Faculty.Name AS FacultyName,
    Course.CourseName
FROM Faculty
JOIN Schedule ON Faculty.FacultyID = Schedule.FacultyID
JOIN Course ON Schedule.CourseID = Course.CourseID
WHERE Course.CourseID IN (
    SELECT CourseID
    FROM Enrollment
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 1
);
SELECT DeptName 
FROM Department 
WHERE DepartmentID IN (
    SELECT DepartmentID 
    FROM Course 
    WHERE CreditHours > 3
    GROUP BY DepartmentID 
    HAVING COUNT(CourseID) > 2
);













