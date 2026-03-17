-- 1-topshiriq

-- talabalar jadvali 
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    grade INT NOT NULL,
    birth_date DATE NOT NULL
);

-- kurslar jadvali 
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);


-- Talabalarni kursalar ro'yxati
CREATE TABLE student_courses (
    id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    grade INT
);


CREATE index simple_index on students(student_id);

COPY students(name, city, grade, birth_date) FROM 'C:/Users/Inomjon/Desktop/students_data.csv' CSV HEADER;

COPY courses(course_name) FROM 'C:/Users/Inomjon/Desktop/course_data.csv' CSV HEADER;

COPY student_courses (student_id, course_id, grade) FROM 'C:/Users/Inomjon/Desktop/student_course_DATA.csv' CSV HEADER;


SELECT * from students order by grade desc;

SELECT * from students order by grade asc limit 10 offset 5;

SELECT city, count(*) FROM students group by city;

SELECT birth_date AS tugilgan_sana FROM students;

SELECT s.student_id, s.name FROM students s JOIN student_courses sc ON s.student_id = sc.student_id
JOIN courses c ON sc.course_id = c.course_id WHERE c.course_name = 'Backend' UNION
SELECT s.student_id, s.name FROM students s JOIN student_courses sc ON s.student_id = sc.student_id
JOIN courses c ON sc.course_id = c.course_id WHERE c.course_name = 'Frontend';

SELECT c.course_name, AVG(sc.grade) AS ortacha_baho FROM student_courses sc JOIN courses c ON sc.course_id = c.course_id
GROUP BY c.course_name
HAVING AVG(sc.grade) > 80;

SELECT * FROM students WHERE grade BETWEEN 70 AND 90 OR city = 'Toshkent';

SELECT * FROM students WHERE name ILIKE 'sh%' OR  name ILIKE '%sh';






-- 2-topshiriq

-- 1. teachers 
CREATE TABLE teachers (
    teacher_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL
);

-- 2. students
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    grade INT NOT NULL,
    birth_date DATE NOT NULL
);

-- 3. courses 
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT REFERENCES teachers(teacher_id)
);

-- 4. student_courses
CREATE TABLE student_courses (
    id SERIAL PRIMARY KEY,
    student_id  INT REFERENCES students(student_id),
    course_id INT REFERENCES courses(course_id),
    grade INT NOT NULL
);


CREATE INDEX students_index ON students(student_id);
CREATE INDEX teachers_index ON teachers(teacher_id);


COPY teachers(name, city) FROM 'C:/Users/Inomjon/Desktop/teacher_data.csv' CSV HEADER;

-- students
COPY students(name, city, grade, birth_date) FROM 'C:/Users/Inomjon/Desktop/students_data.csv' CSV HEADER;

-- courses 
COPY courses(course_name, teacher_id) FROM 'C:/Users/Inomjon/Desktop/course_data.csv' CSV HEADER;

-- student_courses 
COPY student_courses(student_id, course_id, grade) FROM 'C:/Users/Inomjon/Desktop/student_course_DATA.csv' CSV HEADER;


SELECT s.name, sc.grade, c.course_name FROM students s
JOIN student_courses sc ON s.student_id = sc.student_id
JOIN courses c ON sc.course_id = c.course_id
ORDER BY c.course_name, sc.grade DESC LIMIT 10;


SELECT c.course_name, AVG(sc.grade) AS ortacha_baho
FROM student_courses sc
JOIN courses c ON sc.course_id = c.course_id
GROUP BY c.course_name
HAVING AVG(sc.grade) > 85;


SELECT name, city, 'talaba' AS shaxs_turi FROM students UNION 
SELECT name, city, 'o''qituvchi' AS shaxs_turi FROM teachers ORDER BY city;


SELECT * FROM students
WHERE EXTRACT(YEAR FROM AGE(birth_date)) BETWEEN 18 AND 25 OR city = 'Samarqand' OR city = 'Xorazm';


SELECT * FROM students WHERE name LIKE '%o';

SELECT * FROM teachers WHERE name ILIKE 'R%';

SELECT * FROM teachers ORDER BY teacher_id LIMIT 5 OFFSET 20;