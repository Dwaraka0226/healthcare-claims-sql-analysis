-- Total Claims by Provider
SELECT provider_id,
       COUNT(claim_id) AS total_claims,
       SUM(claim_amount) AS total_cost
FROM claims
GROUP BY provider_id
ORDER BY total_cost DESC;

-- Monthly Cost Trend
SELECT 
    DATE_TRUNC('month', claim_date) AS month,
    SUM(claim_amount) AS monthly_cost
FROM claims
GROUP BY month
ORDER BY month;

-- Average Claim Turnaround Time
SELECT 
    AVG(DATEDIFF(day, claim_submitted_date, claim_processed_date)) 
    AS avg_turnaround_days
FROM claims;
