-- Data source for the dashboard
CREATE OR REPLACE VIEW `promolab-518906.promolab.dashboard` AS
SELECT
  ROW_NUMBER() OVER () AS customer_id,
  segment,
  CASE
    WHEN CAST(mens AS INT64) = 1 AND CAST(womens AS INT64) = 1 THEN 'Both'
    WHEN CAST(mens AS INT64) = 1 THEN 'Mens only'
    ELSE 'Womens only'
  END AS past_purchase,
  CAST(visit AS INT64) AS visit,
  CAST(conversion AS INT64) AS conversion,
  spend
FROM `promolab-518906.promolab.Customers`;
