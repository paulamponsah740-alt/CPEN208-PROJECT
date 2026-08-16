# CPEN 208 — Project 1 & 2 Report

**Name:** Paul Badu Amponsah
**Student Number:** 22306021
**Course:** CPEN 208 — Introduction to Software Engineering
**Semester:** First Semester 2025/2026

## 1. Introduction
This project implements a database and web application for a Computer
Engineering Department software system. Project 1 covers the relational
database design and a Next.js 14 application with login, registration, and
a dashboard. Project 2 extends this with a set of API/web service endpoints
that expose the same underlying functionality (students, courses,
enrollment, and fees) over HTTP.

## 2. Database Design
The database is organized under a `cpen208` schema in PostgreSQL and
consists of the following tables:

- **students** — stores each student's personal information: student
  number, name, email, phone, and level.
- **lecturers** — stores lecturer personal and staff information.
- **teaching_assistants** — links a student to a TA role; a TA is modelled
  as a student who has been given TA responsibilities, so this table just
  references `students.student_id`.
- **courses** — course code, title, credit hours, and semester.
- **course_enrollment** — a many-to-many join table connecting students to
  the courses they are enrolled in.
- **lecturer_course_assignment** — links lecturers to the courses they
  teach.
- **lecturer_ta_assignment** — links a TA to the lecturer and course they
  assist with.
- **fee_structure** — defines how much is owed per level per semester.
- **fee_payments** — records each payment a student has made against a fee
  structure entry, allowing partial payments.
- **users** — login credentials (email + hashed password) linked to a
  student record, used by the Next.js app's authentication.

**ER Diagram:** [Insert a diagram here — you can generate one quickly at
dbdiagram.io by pasting in the schema.sql column definitions, or draw it by
hand and photograph/scan it.]

### The `get_outstanding_fees()` function
This PL/pgSQL function calculates, for every student, how much they still
owe. It performs a `LEFT JOIN` from `students` to `fee_structure` (matched
on level) and a second `LEFT JOIN` to `fee_payments` (matched on student
and fee structure). The `LEFT JOIN`s are important because they ensure a
student still appears in the results even if they haven't made any payment
yet — an `INNER JOIN` would silently exclude students with zero payments.
The payments are summed per student with `SUM()` and `GROUP BY`, then
subtracted from the amount due to get the outstanding balance. The result
set is aggregated into a single JSON array using `json_agg()`, matching the
assignment's requirement to return the output as JSON.

## 3. Next.js Application (Project 1)
The application has three main pages: `/register`, `/login`, and
`/dashboard`.

**Registration and login flow:** On registration, the user's password is PaulBadu001
hashed with `bcrypt` before being stored — the plaintext password is never
saved to the database. On login, the submitted password is compared against
the stored hash using `bcrypt.compare()`. If it matches, the server issues a
signed JWT containing the user's ID and role, and stores it in an
`httpOnly` cookie. Using an `httpOnly` cookie (rather than, say,
`localStorage`) means the token can't be read or stolen by client-side
JavaScript, which is a standard protection against XSS-based session theft.

**Dashboard:** On load, the dashboard calls `GET /api/fees/outstanding`.
That route reads the JWT from the cookie, verifies it, and — only if valid
— calls the `get_outstanding_fees()` database function and returns its
JSON result. If there's no valid session, the API returns a 401 and the
page redirects back to `/login`.

**Screenshots:**
-  ![register page](screenshots/register.png)
- ![login page](screenshots/login.png)
-  ![dashboard](screenshots/dashboard.png)

## 4. API / Web Service (Project 2)
The following endpoints implement Project 2's requirement to expose
Project 1's functionality as an API/web service:

| Endpoint | Method | Description |
|---|---|---|
| `/api/students` | GET | Returns all students' personal information |
| `/api/courses` | GET | Returns all courses along with their assigned lecturer |
| `/api/enrollments` | GET | Returns which students are enrolled in which courses |
| `/api/fees/outstanding` | GET | Returns the outstanding balance for every student (calls `get_outstanding_fees()`) |
| `/api/auth/register` | POST | Creates a new student + login account |
| `/api/auth/login` | POST | Authenticates a user and issues a session cookie |
| `/api/auth/logout` | POST | Clears the session cookie |

**Sample response** (`GET /api/fees/outstanding`):
[Insert a screenshot of the JSON response — you can get this by opening
`localhost:3000/api/students` or `.../api/fees/outstanding` directly in
your browser while logged in, or using Postman/curl.]

## 5. Challenges & Assumptions
**Assumptions made:**
- Each level has exactly one fee structure entry per semester (i.e. all
  students in the same level owe the same base amount).
- A teaching assistant is always also a registered student, so
  `teaching_assistants` references `students` rather than being a fully
  separate entity.
- Authentication uses a single `role` field (defaulting to `"student"`) on
  the `users` table rather than a separate roles table, since the
  assignment did not require multiple account types.

**Challenges encountered:**
- Initially, `get_outstanding_fees()` failed with `relation "students" does
  not exist` because `SET search_path` only applies for the duration of the
  script that ran it, not to later calls of the saved function. This was
  fixed by attaching the search path directly to the function definition
  (`SET search_path = cpen208, public`) and to the database itself.
- After clearing seed data with `TRUNCATE`, foreign key inserts failed
  because `TRUNCATE` does not reset auto-increment ID counters by default.
  Adding `RESTART IDENTITY` to the `TRUNCATE` command fixed this so new
  rows start at ID 1 again, matching the IDs referenced in `seed.sql`.

## 6. Conclusion
This project successfully implements a PostgreSQL database covering
student information, fee payments, course enrollment, and lecturer/TA
assignments, along with a Next.js 14 application providing
registration, login, and a fees dashboard (Project 1). It also exposes
this functionality through a set of REST API endpoints (Project 2). The
system meets all stated requirements, including returning outstanding
fees as a JSON array via a dedicated database function.

## Appendix
- GitHub repository URL: https://github.com/paulamponsah740-alt/CPEN208-PROJECT
