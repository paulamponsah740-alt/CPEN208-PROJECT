# CPEN 208 — Project 1 & 2 Report

**Name:** [Your Name]
**Student Number:** [Your Number]
**Course:** CPEN 208 — Introduction to Software Engineering
**Semester:** First Semester 2025/2026

## 1. Introduction
Briefly describe the goal: a database + Next.js app (Project 1) and an API/
web service on top of it (Project 2) for the Computer Engineering
Department's student/fees/course management software.

## 2. Database Design
- Describe each table and why it exists (students, lecturers,
  teaching_assistants, courses, course_enrollment,
  lecturer_course_assignment, lecturer_ta_assignment, fee_structure,
  fee_payments, users).
- Include an ER diagram if you can (even hand-drawn/exported from a tool
  like dbdiagram.io works).
- Explain the `get_outstanding_fees()` function: what it calculates and why
  you used a LEFT JOIN between fee_structure and fee_payments.

## 3. Next.js Application (Project 1)
- Explain the login/register flow: password hashing with bcrypt, JWT stored
  in an httpOnly cookie.
- Explain the dashboard: fetches `/api/fees/outstanding`, requires a valid
  session.
- Screenshot: registration page
- Screenshot: login page
- Screenshot: dashboard with outstanding fees table

## 4. API / Web Service (Project 2)
- List each endpoint and what it does:
  - `GET /api/students`
  - `GET /api/courses`
  - `GET /api/enrollments`
  - `GET /api/fees/outstanding`
  - `POST /api/auth/register`, `POST /api/auth/login`, `POST /api/auth/logout`
- Include a sample request/response (e.g. a screenshot from Postman or curl
  output) for at least the fees endpoint.

## 5. Challenges & Assumptions
- State any assumptions made (e.g. one fee_structure row per level per
  semester, a TA is always also a student).
- Note any issues you ran into and how you solved them.

## 6. Conclusion
Summarize what was built and confirm it meets the requirements.

## Appendix
- GitHub repository URL: [link]
