import { NextResponse } from "next/server";
import { query } from "../../../../lib/db";
import { verifyToken } from "../../../../lib/auth";

// GET /api/fees/outstanding
// Requires a valid login cookie. Calls the get_outstanding_fees() Postgres
// function created in Project 1 and returns its JSON array.
export async function GET(req) {
  const token = req.cookies.get("token")?.value;
  const user = token ? verifyToken(token) : null;
  if (!user) {
    return NextResponse.json({ error: "Not authenticated" }, { status: 401 });
  }

  try {
    const rows = await query(`SELECT cpen208.get_outstanding_fees() AS fees`);
    return NextResponse.json(rows[0].fees);
  } catch (err) {
    console.error(err);
    return NextResponse.json({ error: "Server error" }, { status: 500 });
  }
}
