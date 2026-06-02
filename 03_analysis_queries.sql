-- =====================================================================
-- NSW ECEC Program Performance — Analytical Queries
-- Demonstrates: CTEs, CASE logic, window functions (RANK), equity
-- comparison across SEIFA bands, and quality-mix analysis.
-- =====================================================================

-- Q1. Average attendance by SEIFA band, latest quarter (EQUITY view)
SELECT s.seifa_band,
       ROUND(AVG(p.attendance_rate), 1) AS avg_attendance
FROM performance p
JOIN service s ON p.service_id = s.service_id
WHERE p.quarter = '2024-Q4'
GROUP BY s.seifa_band
ORDER BY avg_attendance DESC;

-- Q2. Quality-rating mix by SEIFA band (CASE + conditional aggregation)
SELECT s.seifa_band,
       SUM(CASE WHEN p.quality_rating = 'Exceeding NQS'  THEN 1 ELSE 0 END) AS exceeding,
       SUM(CASE WHEN p.quality_rating = 'Meeting NQS'    THEN 1 ELSE 0 END) AS meeting,
       SUM(CASE WHEN p.quality_rating = 'Working Towards NQS' THEN 1 ELSE 0 END) AS working_towards
FROM performance p
JOIN service s ON p.service_id = s.service_id
WHERE p.quarter = '2024-Q4'
GROUP BY s.seifa_band;

-- Q3. Attendance trend over quarters (CTE + overall average)
WITH quarterly AS (
    SELECT quarter, AVG(attendance_rate) AS avg_att
    FROM performance
    GROUP BY quarter
)
SELECT quarter, ROUND(avg_att, 1) AS avg_attendance
FROM quarterly
ORDER BY quarter;

-- Q4. Rank services by attendance within each region (WINDOW FUNCTION)
SELECT region, service_name, attendance_rate,
       RANK() OVER (PARTITION BY region ORDER BY attendance_rate DESC) AS rank_in_region
FROM (
    SELECT s.region, s.service_name, p.attendance_rate
    FROM performance p
    JOIN service s ON p.service_id = s.service_id
    WHERE p.quarter = '2024-Q4'
) t
ORDER BY region, rank_in_region;

-- Q5. Services below an 80% attendance target, flagged for follow-up (CASE label)
SELECT s.service_name, s.region, s.seifa_band, p.attendance_rate,
       CASE WHEN p.attendance_rate < 75 THEN 'High concern'
            WHEN p.attendance_rate < 80 THEN 'Monitor'
            ELSE 'On track' END AS status
FROM performance p
JOIN service s ON p.service_id = s.service_id
WHERE p.quarter = '2024-Q4' AND p.attendance_rate < 80
ORDER BY p.attendance_rate ASC;
