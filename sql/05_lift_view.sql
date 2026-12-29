-- Absolute lift of each email over the No E-Mail control (run after 04)
CREATE OR REPLACE VIEW `promolab-518906.promolab.lift` AS
WITH s AS (
  SELECT segment, AVG(visit) AS v, AVG(conversion) AS c, AVG(spend) AS sp
  FROM `promolab-518906.promolab.dashboard`
  GROUP BY segment
)
SELECT
  e.segment,
  (e.v - n.v) * 100 AS visit_lift_points,
  (e.c - n.c) * 100 AS conversion_lift_points,
  e.sp - n.sp AS spend_lift_dollars
FROM s AS e
CROSS JOIN (SELECT * FROM s WHERE segment = 'No E-Mail') AS n
WHERE e.segment != 'No E-Mail';
