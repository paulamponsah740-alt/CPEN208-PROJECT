// lib/db.js
// Single shared Postgres connection pool, reused across API routes.
import { Pool } from "pg";

let pool;

export function getPool() {
  if (!pool) {
    pool = new Pool({
      connectionString: process.env.DATABASE_URL,
    });
  }
  return pool;
}

// Small helper so route files can just do: const rows = await query(sql, params)
export async function query(text, params) {
  const client = getPool();
  const res = await client.query(text, params);
  return res.rows;
}
