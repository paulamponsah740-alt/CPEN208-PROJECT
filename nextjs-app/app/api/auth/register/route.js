import { NextResponse } from "next/server";
import bcrypt from "bcryptjs";
import { query } from "../../../../lib/db";

export async function POST(req) {
  try {
    const { email, password, first_name, last_name, student_number } = await req.json();

    if (!email || !password || !first_name || !last_name || !student_number) {
      return NextResponse.json({ error: "All fields are required" }, { status: 400 });
    }

    // 1. Make sure the student doesn't already exist
    const existing = await query(
      `SELECT user_id FROM cpen208.users WHERE email = $1`,
      [email]
    );
    if (existing.length > 0) {
      return NextResponse.json({ error: "Email already registered" }, { status: 409 });
    }

    // 2. Create the student record
    const studentRows = await query(
      `INSERT INTO cpen208.students (student_number, first_name, last_name, email)
       VALUES ($1, $2, $3, $4)
       RETURNING student_id`,
      [student_number, first_name, last_name, email]
    );
    const studentId = studentRows[0].student_id;

    // 3. Hash the password and create the login user
    const passwordHash = await bcrypt.hash(password, 10);
    await query(
      `INSERT INTO cpen208.users (email, password_hash, student_id, role)
       VALUES ($1, $2, $3, 'student')`,
      [email, passwordHash, studentId]
    );

    return NextResponse.json({ message: "Registered successfully" }, { status: 201 });
  } catch (err) {
    console.error(err);
    return NextResponse.json({ error: "Server error" }, { status: 500 });
  }
}
