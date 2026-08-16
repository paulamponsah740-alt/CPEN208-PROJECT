"use client";
import { useEffect, useState } from "react";
import { useRouter } from "next/navigation";

export default function DashboardPage() {
  const [fees, setFees] = useState(null);
  const [error, setError] = useState("");
  const router = useRouter();

  useEffect(() => {
    fetch("/api/fees/outstanding")
      .then(async (res) => {
        if (res.status === 401) {
          router.push("/login");
          return;
        }
        const data = await res.json();
        setFees(data);
      })
      .catch(() => setError("Could not load fees data"));
  }, [router]);

  async function handleLogout() {
    await fetch("/api/auth/logout", { method: "POST" });
    router.push("/login");
  }

  return (
    <main style={{ maxWidth: 700, margin: "40px auto", background: "#fff", padding: 24, borderRadius: 8 }}>
      <div style={{ display: "flex", justifyContent: "space-between" }}>
        <h1>Dashboard</h1>
        <button onClick={handleLogout}>Log Out</button>
      </div>

      <h2>Outstanding Fees (all students)</h2>
      {error && <p style={{ color: "red" }}>{error}</p>}
      {!fees && !error && <p>Loading...</p>}

      {fees && (
        <table style={{ width: "100%", borderCollapse: "collapse" }}>
          <thead>
            <tr>
              <th style={cellStyle}>Student</th>
              <th style={cellStyle}>Amount Due</th>
              <th style={cellStyle}>Amount Paid</th>
              <th style={cellStyle}>Outstanding</th>
            </tr>
          </thead>
          <tbody>
            {fees.map((f) => (
              <tr key={f.student_id}>
                <td style={cellStyle}>{f.full_name}</td>
                <td style={cellStyle}>{f.amount_due}</td>
                <td style={cellStyle}>{f.amount_paid}</td>
                <td style={cellStyle}>{f.outstanding_balance}</td>
              </tr>
            ))}
          </tbody>
        </table>
      )}
    </main>
  );
}

const cellStyle = { border: "1px solid #ddd", padding: 8, textAlign: "left" };
