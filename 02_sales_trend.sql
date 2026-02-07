Analisis tren penjualan bulanan

SELECT
  FORMAT_DATE('%Y-%m', date) AS month,
  SUM(nett_sales) AS total_nett_sales
FROM `acquired-day-486716-b0.Kimia_Farma.tabel_analisa`
GROUP BY month
ORDER BY month;
