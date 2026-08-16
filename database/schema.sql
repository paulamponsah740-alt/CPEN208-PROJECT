-- CPEN 208 Project 1 - Database Schema
-- Computer Engineering Department Software
-- Covers: Student info, Fees Payments, Course Enrollment,
--         Lecturer-Course assignment, Lecturer-TA assignment

CREATE SCHEMA IF NOT EXISTS cpen208;
SET search_path TO cpen208;

-- 1. STUDENTS: personal information
CREATE TABLE students (
    student_id      SERIAL PRIMARY KEY,
    student_number  VARCHAR(20) UNIQUE NOT NULL,   -- e.g. "10912345"
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    email           VARCHAR(100) UNIQUE NOT NULL,
    phone           VARCHAR(20),
    date_of_birth   DATE,
    level           VARCHAR(10),                    -- e.g. "200"
    created_at      TIMESTAMP DEFAULT NOW()
);

-- 2. LECTURERS
CREATE TABLE lecturers (
    lecturer_id     SERIAL PRIMARY KEY,
    staff_number    VARCHAR(20) UNIQUE NOT NULL,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    email           VARCHAR(100) UNIQUE NOT NULL,
    department      VARCHAR(100) DEFAULT 'Computer Engineering'
);

-- 3. TEACHING ASSISTANTS (TAs)
-- A TA is modelled as a student who assists a lecturer on a course
CREATE TABLE teaching_assistants (
    ta_id           SERIAL PRIMARY KEY,
    student_id      INTEGER NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    UNIQUE (student_id)
);

-- 4. COURSES
CREATE TABLE courses (
    course_id       SERIAL PRIMARY KEY,
    course_code     VARCHAR(20) UNIQUE NOT NULL,     -- e.g. "CPEN 208"
    course_title    VARCHAR(150) NOT NULL,
    credit_hours    INTEGER NOT NULL DEFAULT 3,
    semester        VARCHAR(50) NOT NULL             -- e.g. "First Semester 2025/2026"
);

-- 5. COURSE ENROLLMENT (students <-> courses, many-to-many)
CREATE TABLE course_enrollment (
    enrollment_id   SERIAL PRIMARY KEY,
    student_id      INTEGER NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    course_id       INTEGER NOT NULL REFERENCES courses(course_id) ON DELETE CASCADE,
    enrolled_on     TIMESTAMP DEFAULT NOW(),
    UNIQUE (student_id, course_id)
);

-- 6. LECTURER TO COURSE ASSIGNMENT
CREATE TABLE lecturer_course_assignment (
    assignment_id   SERIAL PRIMARY KEY,
    lecturer_id     INTEGER NOT NULL REFERENCES lecturers(lecturer_id) ON DELETE CASCADE,
    course_id       INTEGER NOT NULL REFERENCES courses(course_id) ON DELETE CASCADE,
    UNIQUE (lecturer_id, course_id)
);

-- 7. LECTURER TO TA ASSIGNMENT (a TA assists a lecturer on a specific course)
CREATE TABLE lecturer_ta_assignment (
    assignment_id   SERIAL PRIMARY KEY,
    lecturer_id     INTEGER NOT NULL REFERENCES lecturers(lecturer_id) ON DELETE CASCADE,
    ta_id           INTEGER NOT NULL REFERENCES teaching_assistants(ta_id) ON DELETE CASCADE,
    course_id       INTEGER NOT NULL REFERENCES courses(course_id) ON DELETE CASCADE,
    UNIQUE (lecturer_id, ta_id, course_id)
);

-- 8. FEES: fee structure per semester/level
CREATE TABLE fee_structure (
    fee_structure_id SERIAL PRIMARY KEY,
    level            VARCHAR(10) NOT NULL,
    semester         VARCHAR(50) NOT NULL,
    amount_due       NUMERIC(10,2) NOT NULL
);

-- 9. FEES PAYMENTS: what each student has actually paid
CREATE TABLE fee_payments (
    payment_id      SERIAL PRIMARY KEY,
    student_id      INTEGER NOT NULL REFERENCES students(student_id) ON DELETE CASCADE,
    fee_structure_id INTEGER NOT NULL REFERENCES fee_structure(fee_structure_id),
    amount_paid     NUMERIC(10,2) NOT NULL DEFAULT 0,
    payment_date    TIMESTAMP DEFAULT NOW(),
    reference       VARCHAR(50)
);

-- 10. USERS (for Next.js login/register - separate from students so any
--     account type, e.g. admin, could log in later)
CREATE TABLE users (
    user_id         SERIAL PRIMARY KEY,
    email           VARCHAR(100) UNIQUE NOT NULL,
    password_hash   TEXT NOT NULL,
    student_id      INTEGER REFERENCES students(student_id) ON DELETE SET NULL,
    role            VARCHAR(20) NOT NULL DEFAULT 'student',
    created_at      TIMESTAMP DEFAULT NOW()
);
