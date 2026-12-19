--- menyaring kondisi - filtering 
SELECT
  order_id,
  status,
  num_of_item,
  created_at,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status = 'Complete';


---having digunakan untuk memfilter agregasi/perhitungan setelah dilakukan group by
--bintang (*) utk menghitung semua, DESC untuk mengurutkan dari yang terbesar 

SELECT
  status,
  COUNT (*) AS total_orders,
  SUM (num_of_item) AS total_items
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status
HAVING SUM (num_of_item) > 25000
ORDER BY total_orders DESC;

--- IN memfilter lebih dari 1 nilai (untuk include or exclude), milih data yang sesuai dengan salah satu nilai dalam daftar, NOT in sebaliknya. IN hanya bisa digunakan di where
SELECT
  order_id,
  status,
  num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status IN ('Complete', 'Shipped');

SELECT
  order_id,
  status,
  num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE status NOT IN ('Cancelled');

--- between memilih nilai dalam rentang
SELECT
  order_id,
  created_at,
  num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2026-01-01' AND '2026-01-31';

SELECT
  status,
  COUNT (*) AS jumlah_order,
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE created_at BETWEEN '2026-01-01' AND '2026-01-31'
GROUP BY status
HAVING COUNT (*) >100
ORDER BY jumlah_order DESC;

--LIKE mencari data yang sesuai dengan pola teks tertentu
SELECT 
id, name
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE name LIKE '%shirt%';

SELECT id, name, department
FROM `bigquery-public-data.thelook_ecommerce.products`
WHERE name LIKE '%mens%'
AND department = 'Men';

-- NULL 
SELECT
  order_id, shipped_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE shipped_at IS NOT NULL 
LIMIT 10;

--NOT , menampilkan 'kecuali' misalnya tidak mau ambil yang complete. kalau NOT IN memilih yang tidak termasuk dalam daftar
SELECT
  order_id, status, num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
WHERE NOT status = 'Complete' 
LIMIT 10;
