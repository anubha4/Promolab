-- PromoLab: Email Marketing Experiment Analysis
-- Table: promolab-518906.promolab.Customers
-- BigQuery mein ek query ko select karke Run dabao.


-- 01. Balance check: kya teeno groups ke customers ek jaise hain?
SELECT
  segment,
  COUNT(*) AS customers,
  ROUND(AVG(recency), 2) AS avg_recency,
  ROUND(AVG(history), 2) AS avg_history,
  ROUND(AVG(CAST(newbie AS INT64)) * 100, 2) AS newbie_pct
FROM `promolab-518906.promolab.Customers`
GROUP BY segment
ORDER BY segment;


-- 02. Campaign results: visit, conversion aur spend
-- 'No E-Mail' wali row baseline (control) hai.
SELECT
  segment,
  COUNT(*) AS customers,
  ROUND(AVG(CAST(visit AS INT64)) * 100, 2) AS visit_rate_pct,
  ROUND(AVG(CAST(conversion AS INT64)) * 100, 2) AS conversion_rate_pct,
  ROUND(AVG(spend), 3) AS avg_spend_per_customer
FROM `promolab-518906.promolab.Customers`
GROUP BY segment
ORDER BY segment;
