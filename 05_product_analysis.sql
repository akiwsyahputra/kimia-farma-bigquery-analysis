Analisis kontribusi produk terhadap penjualan

SELECT
  product_name,
  SUM(nett_sales) AS total_sales,
  SUM(nett_profit) AS total_profit
FROM `acquired-day-486716-b0.Kimia_Farma.tabel_analisa`
GROUP BY product_name
ORDER BY total_sales DESC;
