-- Check that the three groups are similar before comparing them
SELECT
  segment,
  COUNT(*) AS customers,
  ROUND(AVG(recency), 2) AS avg_recency,
  ROUND(AVG(history), 2) AS avg_history,
  ROUND(AVG(CAST(newbie AS INT64)) * 100, 2) AS newbie_pct
FROM `promolab-518906.promolab.Customers`
GROUP BY segment
ORDER BY segment;
