import { NextResponse } from "next/server";
import { query } from "../../../lib/db";

// GET /api/students -> list all students (Student Personal Information)
export async function GET() {
  try {
    const rows = await query(
      `SELECT student_id, student_number, first_name, last_name, email, phone, level
       FROM cpen208.students ORDER BY student_id`
    );
    return NextResponse.json(rows);
  } catch (err) {
    console.error(err);
    return NextResponse.json({ error: "Server error" }, { status: 500 });
  }
}
