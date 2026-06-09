INSERT INTO students (first_name, last_name, email, enrollment_date, major) VALUES
('Emma', 'Wilson', 'emma.wilson@school.edu', '2022-09-01', 'Computer Science'),
('James', 'Chen', 'james.chen@school.edu', '2022-09-01', 'Mathematics'),
('Sophia', 'Rodriguez', 'sophia.rodriguez@school.edu', '2022-09-01', 'Computer Science'),
('Liam', 'Thompson', 'liam.thompson@school.edu', '2021-09-01', 'Physics'),
('Olivia', 'Davis', 'olivia.davis@school.edu', '2023-09-01', 'Computer Science'),
('Noah', 'Martinez', 'noah.martinez@school.edu', '2022-09-01', 'Mathematics'),
('Ava', 'Johnson', 'ava.johnson@school.edu', '2023-09-01', 'Psychology'),
('William', 'Brown', 'william.brown@school.edu', '2021-09-01', 'Computer Science'),
('Isabella', 'Taylor', 'isabella.taylor@school.edu', '2022-09-01', 'Physics'),
('Mason', 'Anderson', 'mason.anderson@school.edu', '2023-09-01', 'Business'),
('Mia', 'White', 'mia.white@school.edu', '2021-09-01', 'Computer Science'),
('Ethan', 'Harris', 'ethan.harris@school.edu', '2022-09-01', 'Mathematics'),
('Charlotte', 'Jackson', 'charlotte.jackson@school.edu', '2023-09-01', 'Psychology'),
('Alexander', 'Thomas', 'alexander.thomas@school.edu', '2021-09-01', 'Business'),
('Amelia', 'Garcia', 'amelia.garcia@school.edu', '2022-09-01', 'Physics'),
('Benjamin', 'Lee', 'benjamin.lee@school.edu', '2023-09-01', 'Computer Science'),
('Harper', 'Walker', 'harper.walker@school.edu', '2021-09-01', 'Business'),
('Sebastian', 'Hall', 'sebastian.hall@school.edu', '2022-09-01', 'Mathematics'),
('Evelyn', 'Allen', 'evelyn.allen@school.edu', '2023-09-01', 'Psychology'),
('Daniel', 'Young', 'daniel.young@school.edu', '2021-09-01', 'Business');

INSERT INTO courses (course_name, course_code, credits, department) VALUES
('Introduction to Computer Science', 'CS101', 3, 'Computer Science'),
('Data Structures', 'CS201', 3, 'Computer Science'),
('Algorithms', 'CS301', 3, 'Computer Science'),
('Calculus I', 'MATH101', 4, 'Mathematics'),
('Linear Algebra', 'MATH201', 3, 'Mathematics'),
('Physics I', 'PHYS101', 4, 'Physics'),
('Physics II', 'PHYS201', 4, 'Physics'),
('Business Principles', 'BUS101', 3, 'Business'),
('Introduction to Psychology', 'PSYC101', 3, 'Psychology'),
('English Composition', 'ENG101', 3, 'English');

-- Emma Wilson (id=1, CS) - high achiever ~3.94 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(1, 1, 4.0, 'Fall', 2023),
(1, 2, 4.0, 'Fall', 2023),
(1, 3, 3.7, 'Spring', 2024),
(1, 4, 4.0, 'Fall', 2023),
(1, 10, 4.0, 'Fall', 2023);

-- James Chen (id=2, Math) - ~3.93 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(2, 1, 3.7, 'Fall', 2022),
(2, 4, 4.0, 'Fall', 2022),
(2, 5, 4.0, 'Spring', 2023),
(2, 10, 4.0, 'Fall', 2022);

-- Sophia Rodriguez (id=3, CS) - ~3.88 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(3, 1, 4.0, 'Fall', 2023),
(3, 2, 3.7, 'Fall', 2023),
(3, 3, 4.0, 'Spring', 2024),
(3, 4, 3.7, 'Fall', 2023),
(3, 10, 4.0, 'Fall', 2023);

-- Liam Thompson (id=4, Physics) - ~3.85 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(4, 4, 4.0, 'Fall', 2021),
(4, 6, 3.7, 'Fall', 2021),
(4, 7, 3.7, 'Spring', 2022),
(4, 10, 4.0, 'Fall', 2021);

-- Olivia Davis (id=5, CS) - ~3.82 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(5, 1, 3.7, 'Fall', 2023),
(5, 2, 3.7, 'Spring', 2024),
(5, 3, 4.0, 'Spring', 2024),
(5, 4, 3.7, 'Fall', 2023),
(5, 10, 4.0, 'Fall', 2023);

-- Noah Martinez (id=6, Math) - ~3.78 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(6, 1, 3.7, 'Fall', 2022),
(6, 4, 3.7, 'Fall', 2022),
(6, 5, 4.0, 'Spring', 2023),
(6, 10, 3.7, 'Fall', 2022);

-- Ava Johnson (id=7, Psychology) - ~3.75 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(7, 4, 3.7, 'Fall', 2023),
(7, 8, 4.0, 'Fall', 2023),
(7, 9, 4.0, 'Fall', 2023),
(7, 10, 3.3, 'Fall', 2023);

-- William Brown (id=8, CS) - ~3.68 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(8, 1, 3.3, 'Fall', 2021),
(8, 2, 3.7, 'Spring', 2022),
(8, 3, 3.7, 'Fall', 2022),
(8, 4, 3.7, 'Fall', 2021),
(8, 10, 4.0, 'Fall', 2021);

-- Isabella Taylor (id=9, Physics) - ~3.58 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(9, 4, 3.7, 'Fall', 2022),
(9, 6, 3.3, 'Fall', 2022),
(9, 7, 3.7, 'Spring', 2023),
(9, 10, 4.0, 'Fall', 2022);

-- Mason Anderson (id=10, Business) - ~3.50 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(10, 4, 3.7, 'Fall', 2023),
(10, 8, 3.7, 'Fall', 2023),
(10, 9, 3.3, 'Fall', 2023),
(10, 10, 3.3, 'Fall', 2023);

-- Mia White (id=11, CS) - ~3.46 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(11, 1, 3.3, 'Fall', 2021),
(11, 2, 3.7, 'Spring', 2022),
(11, 3, 3.3, 'Fall', 2022),
(11, 4, 3.7, 'Fall', 2021),
(11, 10, 3.3, 'Fall', 2021);

-- Ethan Harris (id=12, Math) - ~3.43 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(12, 1, 3.7, 'Fall', 2022),
(12, 4, 3.3, 'Fall', 2022),
(12, 5, 3.3, 'Spring', 2023),
(12, 10, 3.7, 'Fall', 2022);

-- Charlotte Jackson (id=13, Psychology) - ~3.33 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(13, 4, 3.0, 'Fall', 2023),
(13, 8, 3.3, 'Fall', 2023),
(13, 9, 3.7, 'Fall', 2023),
(13, 10, 3.3, 'Fall', 2023);

-- Alexander Thomas (id=14, Business) - ~3.30 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(14, 4, 3.3, 'Fall', 2021),
(14, 8, 3.3, 'Spring', 2022),
(14, 9, 3.3, 'Fall', 2022),
(14, 10, 3.3, 'Fall', 2021);

-- Amelia Garcia (id=15, Physics) - ~3.15 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(15, 4, 3.0, 'Fall', 2022),
(15, 6, 3.3, 'Fall', 2022),
(15, 7, 3.3, 'Spring', 2023),
(15, 10, 3.0, 'Fall', 2022);

-- Benjamin Lee (id=16, CS) - ~3.12 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(16, 1, 3.0, 'Fall', 2023),
(16, 2, 3.3, 'Spring', 2024),
(16, 3, 3.0, 'Spring', 2024),
(16, 4, 3.3, 'Fall', 2023),
(16, 10, 3.0, 'Fall', 2023);

-- Harper Walker (id=17, Business) - ~3.00 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(17, 4, 3.0, 'Fall', 2021),
(17, 8, 3.0, 'Spring', 2022),
(17, 9, 3.0, 'Fall', 2022),
(17, 10, 3.0, 'Fall', 2021);

-- Sebastian Hall (id=18, Math) - ~2.85 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(18, 1, 2.7, 'Fall', 2022),
(18, 4, 3.0, 'Fall', 2022),
(18, 5, 2.7, 'Spring', 2023),
(18, 10, 3.0, 'Fall', 2022);

-- Evelyn Allen (id=19, Psychology) - ~2.68 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(19, 4, 2.7, 'Fall', 2023),
(19, 8, 2.7, 'Fall', 2023),
(19, 9, 3.0, 'Fall', 2023),
(19, 10, 2.3, 'Fall', 2023);

-- Daniel Young (id=20, Business) - ~2.50 GPA
INSERT INTO grades (student_id, course_id, grade, semester, year) VALUES
(20, 4, 2.3, 'Fall', 2021),
(20, 8, 2.7, 'Spring', 2022),
(20, 9, 2.3, 'Fall', 2022),
(20, 10, 2.7, 'Fall', 2021);
