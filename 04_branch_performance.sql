Evaluasi performa cabang berdasarkan profit dan rating

SELECT
  branch_name,
  kota,
  AVG(rating_cabang) AS avg_rating,
  SUM(nett_profit) AS total_profit
FROM `acquired-day-486716-b0.Kimia_Farma.tabel_analisa`
GROUP BY branch_name, kota
ORDER BY total_profit DESC;
