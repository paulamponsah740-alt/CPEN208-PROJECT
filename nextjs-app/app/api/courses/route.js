import { NextResponse } from "next/server";
import { query } from "../../../lib/db";

// GET /api/courses -> list all courses, with lecturer names
// (Course Enrollment + Lecturer to Course Assignment functionality)
export async function GET() {
  try {
    const rows = await query(
      `SELECT c.course_id, c.course_code, c.course_title, c.semester,
              l.first_name || ' ' || l.last_name AS lecturer_name
       FROM cpen208.courses c
       LEFT JOIN cpen208.lecturer_course_assignment lca ON lca.course_id = c.course_id
       LEFT JOIN cpen208.lecturers l ON l.lecturer_id = lca.lecturer_id
       ORDER BY c.course_id`
    );
    return NextResponse.json(rows);
  } catch (err) {
    console.error(err);
    return NextResponse.json({ error: "Server error" }, { status: 500 });
  }
}
