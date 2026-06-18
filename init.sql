-- Roll Number: l1f22bscs0277
-- Student Course Management System - Initial Data

CREATE TABLE IF NOT EXISTS students (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(100) NOT NULL,
    semester INT NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    enrolled_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO students (name, department, semester, email) VALUES
    ('Ali Hassan',   'Computer Science',       3, 'ali.hassan@university.edu.pk'),
    ('Sara Malik',   'Software Engineering',   5, 'sara.malik@university.edu.pk'),
    ('Usman Tariq',  'Data Science',           7, 'usman.tariq@university.edu.pk');

SELECT * FROM students;
