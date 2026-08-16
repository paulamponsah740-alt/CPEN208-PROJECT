# CPEN 208 — Project 1 & 2

## What's in here
```
database/
  schema.sql     -> creates the cpen208 schema and all tables
  seed.sql       -> sample data (REPLACE student names with your real classmates)
  functions.sql  -> get_outstanding_fees() function, returns JSON array
nextjs-app/
  Next.js 14 app: /login, /register, /dashboard
  API routes under app/api/ (this also satisfies Project 2's "API/web service")
```

## 1. Set up PostgreSQL
```bash
createdb cpen208_db
psql -d cpen208_db -f database/schema.sql
psql -d cpen208_db -f database/functions.sql
psql -d cpen208_db -f database/seed.sql
```
Test the function:
```bash
psql -d cpen208_db -c "SELECT cpen208.get_outstanding_fees();"
```

## 2. Take a database backup (required for submission)
```bash
pg_dump cpen208_db > database/database_backup.dump
```

## 3. Run the Next.js app
```bash
cd nextjs-app
cp .env.local.example .env.local
# edit .env.local: put your real DATABASE_URL and a JWT_SECRET
npm install
npm run dev
```
Visit http://localhost:3000 — it redirects to /login.
- Register a new account at /register
- Log in at /login
- /dashboard shows the outstanding fees table pulled from get_outstanding_fees()

## 4. What satisfies each requirement
- **Student personal info** -> `students` table, `/api/students`
- **Fees payments** -> `fee_structure`, `fee_payments` tables, `get_outstanding_fees()` function, `/api/fees/outstanding`
- **Course enrollment** -> `course_enrollment` table, `/api/enrollments`
- **Lecturer to course assignment** -> `lecturer_course_assignment` table, `/api/courses`
- **Lecturer to TA assignment** -> `teaching_assistants`, `lecturer_ta_assignment` tables
- **Next.js login/register/dashboard** -> `app/login`, `app/register`, `app/dashboard`
- **Project 2 API/web service** -> everything under `nextjs-app/app/api/`

## 5. Before you submit
- [ ] Replace seed data student names with your actual class list
- [ ] Push to a GitHub repo (`git init`, `git add .`, `git commit`, `git push`)
- [ ] Include the schema/seed/function SQL files in the repo
- [ ] Include `database/database_backup.dump`
- [ ] Write the report (see REPORT_TEMPLATE.md) and export it to PDF
