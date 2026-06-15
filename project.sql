-- انشاء الجداول
-- Create Tables
CREATE TABLE Teachers (
id INT PRIMARY KEY,
teacher_name VARCHAR(100) NOT NULL,
birth_date DATE,
gender CHAR(1),
email VARCHAR(100),
office_number INT
);
CREATE TABLE Student (
id INT PRIMARY KEY,
student_name VARCHAR(100) NOT NULL,
birth_date DATE,
nationality VARCHAR(50),
admission_date DATE,
email VARCHAR(100),
academic_level VARCHAR(20),
track VARCHAR(20),
gpa DECIMAL(5.2)
);
CREATE TABLE Subjects (
id INT PRIMARY KEY,
subject_name VARCHAR(100) NOT NULL
);
-- ادخال بيانات المعلمين
INSERT INTO Teachers VALUES (1,"أحمد المنصور",'1980-05-12',"M",'ahmed@school.edu',101);
INSERT INTO Teachers VALUES (2,"سارة العتيبي",'1985-08-22',"F",'sara@school.edu',102);
INSERT INTO Teachers VALUES (3,"خالد الشمري", '1978-01-30',"M",'khaled@school.edu',103);
INSERT INTO Teachers VALUES (4,"فاطمة الدوسري",'1990-11-05',"F",'fatima@school.edu',104);
INSERT INTO Teachers VALUES (5,"محمد القحطاني",'1983-04-15',"M",'mahammad@school.edu',105);
-- ادخال بيانات المواد
INSERT INTO Subjects VALUES (1,'الرياضيات');
INSERT INTO Subjects VALUES (2,'الفيزياء');
INSERT INTO Subjects VALUES (3,'الكيمياء');
INSERT INTO Subjects VALUES (4,'اللغة العربية');
INSERT INTO Subjects VALUES (5,'التاريخ');
INSERT INTO Subjects VALUES (6,'اللغة الانجليزية');
-- ادخال بيانات الطلاب
INSERT INTO Student VALUES (1,'فهد العتيبي','2008-01-10','سعودي','2024-01-09','fahad@student.edu',1,'علمي','95.50');
INSERT INTO Student VALUES (2,'أمل الشهراني','2007-01-10','سعودي','2023-01-09','amal@student.edu',3,'انساني','88.20');
INSERT INTO Student VALUES (3,'عمر الفاروق','2007-11-14','مصري','2023-01-09','omar@student.edu',1,'علمي','91.00');
INSERT INTO Student VALUES (4,'جنى القحطاني','2005-01-10','سعودي','2023-11-09','jana@student.edu',5,'علمي','99.10');
INSERT INTO Student VALUES (5,'سلمان الحربي','2005-01-10','سعودي','2024-08-09','salman@student.edu',3,'انساني','75.40');
INSERT INTO Student VALUES (6,'مشاعل الشمري','2005-01-10','سعودي','2023-01-19','meshael@student.edu',2,'علمي','84.60');
INSERT INTO Student VALUES (7,'عبدالعزيز الزهراني','2005-01-10','سعودي','2023-01-09','abdulaziz@student.edu',6,'انساني','93.00');
INSERT INTO Student VALUES (8,'شهد المطيري','2005-01-10','سعودي','2022-01-15','shahd@student.edu',4,'علمي','96.80');
INSERT INTO Student VALUES (9,'يوسف الصالح','2005-01-10','أردني','2024-01-09','yousf@student.edu',1,'علمي','89.25');
INSERT INTO Student VALUES (10,'رنا الغامدي','2005-01-10','سعودي','2023-04-05','rana@student.edu',5,'انساني','92.15');
INSERT INTO Student VALUES (11,'خالد العيسى','2005-01-10','سعودي','2024-11-11','khald@student.edu',3,'علمي','81.00');
INSERT INTO Student VALUES (12,'سارة الدوسري','2005-01-10','سعودي','2024-01-09','sarad@student.edu',2,'انساني','87.50');
INSERT INTO Student VALUES (13,'عبدالله السديري','2005-01-10','سعودي','2023-07-09','abdullah@student.edu',6,'علمي','94.40');
INSERT INTO Student VALUES (14,'ريم السالم','2005-01-10','سعودي','2023-10-09','reem@student.edu',4,'انساني','90.00');
INSERT INTO Student VALUES (15,'بدر البقمي','2005-01-10','سعودي','2022-11-07','badr@student.edu',1,'علمي','78.90');
-- عرض الجداول المتوفرة
SHOW TABLES;
-- استعراض بيانات كل جدول
SELECT * FROM Teachers;
SELECT * FROM Student;
SELECT * FROM Subjects;
--ترتيب الطلاب تصاعدياَ
SELECT * FROM Student ORDER BY student_name ASC;
-- استخدام اسم مستعار للعمود
SELECT id, student_name AS "اسم الطالب",gpa FROM Student;
-- تحديث وتعديل البيانات
UPDATE Student SET amail = 'fahad.new@student.edu' WHERE id = 1;
UPDATE Teachers SET office_number = 505 WHERE id = 3;
--تغيير اسم جدول المواد
ALTER TABLE Subjects RENAME TO School_Subjects;
