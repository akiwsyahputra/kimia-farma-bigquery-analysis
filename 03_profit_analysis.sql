Analisis total profit per cabang

SELECT
  branch_name,
  SUM(nett_profit) AS total_nett_profit
FROM `acquired-day-486716-b0.Kimia_Farma.tabel_analisa`
GROUP BY branch_name
ORDER BY total_nett_profit DESC;
