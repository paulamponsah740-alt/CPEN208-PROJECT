"use client";
import { useState } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";

export default function RegisterPage() {
  const [form, setForm] = useState({
    first_name: "", last_name: "", student_number: "", email: "", password: "",
  });
  const [error, setError] = useState("");
  const router = useRouter();

  function update(field) {
    return (e) => setForm({ ...form, [field]: e.target.value });
  }

  async function handleSubmit(e) {
    e.preventDefault();
    setError("");
    const res = await fetch("/api/auth/register", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(form),
    });
    if (res.ok) {
      router.push("/login");
    } else {
      const data = await res.json();
      setError(data.error || "Registration failed");
    }
  }

  return (
    <main style={{ maxWidth: 400, margin: "60px auto", background: "#fff", padding: 24, borderRadius: 8 }}>
      <h1>Register</h1>
      <form onSubmit={handleSubmit}>
        <label>First Name</label>
        <input value={form.first_name} onChange={update("first_name")} required
          style={{ width: "100%", padding: 8, marginBottom: 12 }} />

        <label>Last Name</label>
        <input value={form.last_name} onChange={update("last_name")} required
          style={{ width: "100%", padding: 8, marginBottom: 12 }} />

        <label>Student Number</label>
        <input value={form.student_number} onChange={update("student_number")} required
          style={{ width: "100%", padding: 8, marginBottom: 12 }} />

        <label>Email</label>
        <input type="email" value={form.email} onChange={update("email")} required
          style={{ width: "100%", padding: 8, marginBottom: 12 }} />

        <label>Password</label>
        <input type="password" value={form.password} onChange={update("password")} required
          style={{ width: "100%", padding: 8, marginBottom: 12 }} />

        {error && <p style={{ color: "red" }}>{error}</p>}

        <button type="submit" style={{ padding: "8px 16px" }}>Register</button>
      </form>
      <p>Already have an account? <Link href="/login">Log in</Link></p>
    </main>
  );
}
