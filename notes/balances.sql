-- Illustrative token balances, one holder and one asset. SQLite.
WITH balances(previous_units, current_units) AS (
  VALUES (999000, 1001800)
)
SELECT previous_units, current_units,
       current_units - previous_units AS net_change,
       ROUND(100.0 * (current_units - previous_units)
             / NULLIF(previous_units, 0), 2) AS change_pct
FROM balances;
