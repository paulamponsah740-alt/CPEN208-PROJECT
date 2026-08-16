-- CPEN 208 Project 1 - Database Function
-- Calculates outstanding fees for every student and returns a JSON array.
-- Outstanding = amount_due (from fee_structure, matched by the student's
-- level + semester) minus the sum of what they've actually paid.

SET search_path TO cpen208;

CREATE OR REPLACE FUNCTION get_outstanding_fees()
RETURNS JSON AS $$
DECLARE
    result JSON;
BEGIN
    SELECT json_agg(t)
    INTO result
    FROM (
        SELECT
            s.student_id,
            s.student_number,
            s.first_name || ' ' || s.last_name AS full_name,
            COALESCE(fs.amount_due, 0)          AS amount_due,
            COALESCE(SUM(fp.amount_paid), 0)    AS amount_paid,
            COALESCE(fs.amount_due, 0) - COALESCE(SUM(fp.amount_paid), 0)
                                                 AS outstanding_balance
        FROM students s
        LEFT JOIN fee_structure fs
               ON fs.level = s.level
        LEFT JOIN fee_payments fp
               ON fp.student_id = s.student_id
              AND fp.fee_structure_id = fs.fee_structure_id
        GROUP BY s.student_id, s.student_number, s.first_name, s.last_name, fs.amount_due
        ORDER BY s.student_id
    ) t;

    RETURN COALESCE(result, '[]'::json);
END;
$$ LANGUAGE plpgsql;

-- Example usage:
-- SELECT get_outstanding_fees();
