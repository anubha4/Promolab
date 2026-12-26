-- Campaign results by past purchase type
SELECT
  CASE
    WHEN CAST(mens AS INT64) = 1 AND CAST(womens AS INT64) = 1 THEN 'Both'
    WHEN CAST(mens AS INT64) = 1 THEN 'Mens only'
    ELSE 'Womens only'
  END AS past_purchase,
  segment,
  COUNT(*) AS customers,
  ROUND(AVG(CAST(visit AS INT64)) * 100, 2) AS visit_rate_pct,
  ROUND(AVG(CAST(conversion AS INT64)) * 100, 2) AS conversion_rate_pct,
  ROUND(AVG(spend), 3) AS avg_spend
FROM `promolab-518906.promolab.Customers`
GROUP BY past_purchase, segment
ORDER BY past_purchase, segment;
