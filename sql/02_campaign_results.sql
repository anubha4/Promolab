-- Visit, conversion and spend by campaign (No E-Mail is the control)
SELECT
  segment,
  COUNT(*) AS customers,
  ROUND(AVG(CAST(visit AS INT64)) * 100, 2) AS visit_rate_pct,
  ROUND(AVG(CAST(conversion AS INT64)) * 100, 2) AS conversion_rate_pct,
  ROUND(AVG(spend), 3) AS avg_spend_per_customer
FROM `promolab-518906.promolab.Customers`
GROUP BY segment
ORDER BY segment;
