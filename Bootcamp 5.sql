-- case when, kayak bikin alias supaya kategori lebih mudah dimengerti
SELECT 
  order_id,
  status,
CASE
WHEN status = 'Complete' THEN 'Selesai'
WHEN status = 'Shipped' THEN 'Dikirim'
WHEN status = 'Processing' THEN 'Diproses'
WHEN status = 'Cancelled' THEN 'Dibatalkan'
WHEN status = 'Returned' THEN 'Dikembalikan'
ELSE 'Status Lain'
END AS status_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

-- DISTINCT untuk lihat unique value dari status dan status kategori. case when harus ditutup dengan END, abis itu disort ascending 
SELECT 
DISTINCT
  status,
  CASE
  WHEN status = 'Complete' THEN 'Selesai'
  WHEN status = 'Shipped' THEN 'Dikirim'
  ELSE 'Status Lain'
END AS status_category
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

-- case when kondisi angka
SELECT
  order_id,
  num_of_item,
CASE
  WHEN num_of_item <=2 THEN 'Sedikit'
  WHEN num_of_item <=4 THEN 'Sedang'
  ELSE 'Banyak'
END AS item_category 
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

-- 2 kondisi
SELECT
  order_id,
  status, 
  num_of_item,
CASE
  WHEN status = 'Complete'
  AND num_of_item >=3 THEN 'Complete-Banyak Item'
  WHEN status = 'Complete'
  THEN 'Complete-Sedikit Item'
  ELSE 'Status Lain'
END AS order_category 
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;

--latihan
SELECT
  order_id,
  status, 
  num_of_item,
CASE
  WHEN status = 'Complete'AND num_of_item >=3 THEN 'Complete-Banyak Item'
  WHEN status = 'Complete'THEN 'Complete-Sedikit Item'
  ELSE 'Status Lain'
END AS order_category 
FROM `bigquery-public-data.thelook_ecommerce.orders`
LIMIT 10;


SELECT
DISTINCT
  status, 
  num_of_item,
CASE
  WHEN status = 'Complete'AND num_of_item >=3 THEN 'Complete-Banyak Item'
  WHEN status = 'Complete'THEN 'Complete-Sedikit Item'
  ELSE 'Status Lain'
END AS order_category 
FROM `bigquery-public-data.thelook_ecommerce.orders`;
---LIMIT 10;

SELECT
DISTINCT
  status, 
 CASE
  WHEN status = 'Complete'OR status = 'Shipped' THEN 'Order Selesai/Dikirim'
  WHEN status = 'Cancelled'OR status = 'Returned' THEN 'Order Bermasalah'
  ELSE 'Dalam Proses'
END AS order_category 
FROM `bigquery-public-data.thelook_ecommerce.orders`;
---LIMIT 10;

--join. inner join: mengambil data dimana kedua tabel isinya sama, left join: dipake kalau dua datanya beda jumlahnya, misal tabel 1 10 row, tabel 2 hanay 5 row, maka sisanya akan jadi null
-- o dan u dibelakang 'from' untuk fungsi alias, ON sebagai key join, dari tabel o dan tabel u yang mau dijoin adalah user_id
SELECT
  o.order_id,
  o.status,
  o.created_at,
  u.first_name,
  u.last_name
FROM `bigquery-public-data.thelook_ecommerce.orders`o
INNER JOIN `bigquery-public-data.thelook_ecommerce.users`u 
ON o.user_id = u.id
LIMIT 5;