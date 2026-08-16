-- CPEN 208 Project 1 - Seed Data
-- NOTE: The assignment says "use your class as the data sample" -- replace
-- the student names below with your actual classmates' names before you
-- submit (or at least add yourself for real). Everything else can stay.

SET search_path TO cpen208;

-- Courses
INSERT INTO courses (course_code, course_title, credit_hours, semester) VALUES
('CPEN 208', 'Introduction to Software Engineering', 3, 'First Semester 2025/2026'),
('CPEN 205', 'Digital Systems Design',               3, 'First Semester 2025/2026'),
('CPEN 211', 'Data Structures and Algorithms',       3, 'First Semester 2025/2026');

-- Lecturers
INSERT INTO lecturers (staff_number, first_name, last_name, email) VALUES
('STF001', 'Kwame', 'Owusu',    'kwame.owusu@ug.edu.gh'),
('STF002', 'Abena', 'Mensah',   'abena.mensah@ug.edu.gh');

-- Students
INSERT INTO students (student_number, first_name, last_name, email, phone, level) VALUES
('10912345', 'John',      'Assiamah', 'john.assiamah@st.ug.edu.gh',   '0244000001', '200'),
('10912346', 'Ama',       'Boateng',  'ama.boateng@st.ug.edu.gh',     '0244000002', '200'),
('10912347', 'Kojo',      'Antwi',    'kojo.antwi@st.ug.edu.gh',      '0244000003', '200'),
('10912348', 'Efua',      'Sarpong',  'efua.sarpong@st.ug.edu.gh',    '0244000004', '200'),
('10912349', 'Yaw',       'Darko',    'yaw.darko@st.ug.edu.gh',       '0244000005', '200'),
('10912350', 'Nana Yaa',  'Ofori',    'nanayaa.ofori@st.ug.edu.gh',   '0244000006', '200'),
('10912351', 'Kwabena',   'Addo',     'kwabena.addo@st.ug.edu.gh',    '0244000007', '200'),
('10912352', 'Akosua',    'Frimpong', 'akosua.frimpong@st.ug.edu.gh', '0244000008', '200'),
('10912353', 'Emmanuel',  'Tetteh',   'emmanuel.tetteh@st.ug.edu.gh', '0244000009', '200'),
('10912354', 'Adjoa',     'Amoah',    'adjoa.amoah@st.ug.edu.gh',     '0244000010', '200'),
('10912355', 'Kwesi',     'Appiah',   'kwesi.appiah@st.ug.edu.gh',    '0244000011', '200'),
('10912356', 'Abigail',   'Owusu',    'abigail.owusu@st.ug.edu.gh',   '0244000012', '200'),
('10912357', 'Nathaniel', 'Kusi',     'nathaniel.kusi@st.ug.edu.gh',  '0244000013', '200'),
('10912358', 'Rita',      'Asante',   'rita.asante@st.ug.edu.gh',     '0244000014', '200'),
('10912359', 'Solomon',   'Gyamfi',   'solomon.gyamfi@st.ug.edu.gh',  '0244000015', '200');

-- Two of the students are also TAs
INSERT INTO teaching_assistants (student_id) VALUES (2), (9);  -- Ama Boateng, Emmanuel Tetteh

-- Course enrollment
INSERT INTO course_enrollment (student_id, course_id) VALUES
(1, 1), (1, 2),
(2, 1), (2, 3),
(3, 1),
(4, 1), (4, 2),
(5, 1), (5, 3),
(6, 1), (6, 2),
(7, 1),
(8, 1), (8, 3),
(9, 1), (9, 2),
(10, 1),
(11, 1), (11, 3),
(12, 1), (12, 2),
(13, 1),
(14, 1), (14, 3),
(15, 1), (15, 2);

-- Lecturer to course assignment
INSERT INTO lecturer_course_assignment (lecturer_id, course_id) VALUES
(1, 1), (1, 2),
(2, 3);

-- Lecturer to TA assignment
-- ta_id 1 = Ama Boateng (TAs for CPEN 208 under Kwame Owusu)
-- ta_id 2 = Emmanuel Tetteh (TAs for CPEN 211 under Abena Mensah)
INSERT INTO lecturer_ta_assignment (lecturer_id, ta_id, course_id) VALUES
(1, 1, 1),
(2, 2, 3);

-- Fee structure
INSERT INTO fee_structure (level, semester, amount_due) VALUES
('200', 'First Semester 2025/2026', 3500.00);

-- Fee payments (mixed: some fully paid, some partial, some nothing paid)
INSERT INTO fee_payments (student_id, fee_structure_id, amount_paid, reference) VALUES
(1,  1, 3500.00, 'REF-001'),  -- fully paid
(2,  1, 2000.00, 'REF-002'),  -- 1500 outstanding
(3,  1, 0.00,    'REF-003'),  -- nothing paid, 3500 outstanding
(4,  1, 1750.00, 'REF-004'),  -- 1750 outstanding
(5,  1, 3500.00, 'REF-005'),  -- fully paid
(6,  1, 3500.00, 'REF-006'),  -- fully paid
(7,  1, 500.00,  'REF-007'),  -- 3000 outstanding
(8,  1, 3500.00, 'REF-008'),  -- fully paid
(9,  1, 2500.00, 'REF-009'),  -- 1000 outstanding
(10, 1, 0.00,    'REF-010'),  -- nothing paid, 3500 outstanding
(11, 1, 3500.00, 'REF-011'),  -- fully paid
(12, 1, 1200.00, 'REF-012'),  -- 2300 outstanding
(13, 1, 3500.00, 'REF-013'),  -- fully paid
(14, 1, 3000.00, 'REF-014'),  -- 500 outstanding
(15, 1, 0.00,    'REF-015');  -- nothing paid, 3500 outstanding

-- Demo login users (password is bcrypt hash of "password123" for all)
-- Hash generated with bcrypt, 10 rounds
INSERT INTO users (email, password_hash, student_id, role) VALUES
('john.assiamah@st.ug.edu.gh', '$2b$10$8K1p/a0dURXAm7QhbLZWZORsc9LDo8VEIRe7q.RXcOWGzMfDPXsMy', 1, 'student');
