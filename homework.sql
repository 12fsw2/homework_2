CREATE DATABASE homework2;

\c homework2;

CREATE TABLE talabalar (
    student_id serial primary key,
    ism varchar(100) not null,
    shahar varchar(100),
    yosh int,
    birth_date date
);


\copy talabalar(ism, shahar, yosh, birth_date) FROM 'C:/Users/User/OneDrive/Desktop/data (3).csv' CSV HEADER;


select * from talabalar;


CREATE TABLE oqituvchilar (
    teacher_id SERIAL PRIMARY KEY,
    ism VARCHAR(100) not null,
    shahar VARCHAR(100)
);



INSERT INTO oqituvchilar (ism, shahar) VALUES
('Ali', 'Toshkent'),
('Vali', 'Samarqand'),
('Hasan', 'Buxoro');





CREATE TABLE kurslar (
    kurs_id SERIAL PRIMARY KEY,
    student_id INT,
    oqituvchi_id INT,
    kurs_nomi VARCHAR(100),
    baho INT
);

INSERT INTO kurslar (student_id, oqituvchi_id, kurs_nomi, baho) VALUES
(1, 1, 'Matematika', 85),
(2, 1, 'Fizika', 90),
(3, 2, 'Ingliz tili', 78),
(4, 2, 'Dasturlash', 95),
(5, 3, 'Tarix', 88);

-- tekshirish
SELECT * FROM kurslar ORDER BY baho DESC;

SELECT * FROM talabalar LIMIT 5;
SELECT * FROM oqituvchilar;


-- LIMIT va OFFSET
SELECT * FROM talabalar LIMIT 5;

SELECT * FROM talabalar
ORDER BY student_id
OFFSET 5 LIMIT 5;



-- GROUP BY

SELECT shahar, COUNT(*) AS talabalar_soni
FROM talabalar
GROUP BY shahar;


-- AS

SELECT birth_date AS tugilgan_sana
FROM talabalar;


-- UNION

SELECT ism FROM talabalar
UNION
SELECT ism FROM oqituvchilar;


-- BETWEEN, AND, OR
SELECT * FROM talabalar WHERE yosh BETWEEN 18 AND 25;

SELECT * FROM talabalar WHERE shahar = 'Illela' OR shahar = 'Anaheim ';


-- LIKE va ILIKE
SELECT * FROM talabalar WHERE ism LIKE 'A%';


SELECT * FROM talabalar WHERE ism ILIKE 'a%';