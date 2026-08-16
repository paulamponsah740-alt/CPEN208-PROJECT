import { NextResponse } from "next/server";
import { query } from "../../../lib/db";

// GET /api/enrollments -> which students are enrolled in which courses
export async function GET() {
  try {
    const rows = await query(
      `SELECT ce.enrollment_id,
              s.first_name || ' ' || s.last_name AS student_name,
              c.course_code, c.course_title
       FROM cpen208.course_enrollment ce
       JOIN cpen208.students s ON s.student_id = ce.student_id
       JOIN cpen208.courses c ON c.course_id = ce.course_id
       ORDER BY ce.enrollment_id`
    );
    return NextResponse.json(rows);
  } catch (err) {
    console.error(err);
    return NextResponse.json({ error: "Server error" }, { status: 500 });
  }
}
