Membuat tabel analisa Kimia Farma
Tabel ini menjadi sumber utama untuk seluruh analisis

CREATE OR REPLACE TABLE
  `acquired-day-486716-b0.Kimia_Farma.tabel_analisa` AS
SELECT
  ft.transaction_id,
  ft.date,
  kc.branch_id,
  kc.branch_name,
  kc.kota,
  kc.provinsi,
  kc.rating AS rating_cabang,
  p.product_id,
  p.product_name,
  p.price AS actual_price,
  ft.discount_percentage,

  Perhitungan nett sales
  (p.price * (1 - ft.discount_percentage)) AS nett_sales,

  Penentuan gross laba berdasarkan harga
  CASE
    WHEN p.price <= 50000 THEN 0.10
    WHEN p.price <= 100000 THEN 0.15
    ELSE 0.20
  END AS percentage_gross_laba,

  Perhitungan nett profit
  (p.price * (1 - ft.discount_percentage)) *
  CASE
    WHEN p.price <= 50000 THEN 0.10
    WHEN p.price <= 100000 THEN 0.15
    ELSE 0.20
  END AS nett_profit,

  ft.rating AS rating_transaksi

FROM `acquired-day-486716-b0.Kimia_Farma.kf_final_transaction` ft
JOIN `acquired-day-486716-b0.Kimia_Farma.kf_product` p
  ON ft.product_id = p.product_id
JOIN `acquired-day-486716-b0.Kimia_Farma.kf_kantor_cabang` kc
  ON ft.branch_id = kc.branch_id;
