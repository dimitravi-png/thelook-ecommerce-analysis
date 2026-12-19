--- Query 1
SELECT * 
FROM `bigquery-public-data.thelook_ecommerce.users` 
LIMIT 20;

--- Query 2
SELECT
  order_id,
  status,
  created_at
from `bigquery-public-data.thelook_ecommerce.orders` 
limit 10; 

--- Query 3
SELECT
  order_id,
  status,
  created_at
from `bigquery-public-data.thelook_ecommerce.orders` 
order by created_at DESC 
limit 10; 

--- Query 4
SELECT
  order_id,
  status,
  created_at
from `bigquery-public-data.thelook_ecommerce.orders` 
where status = 'Complete'
limit 10;

SELECT
  DISTINCT status
  from `bigquery-public-data.thelook_ecommerce.orders`; 


SELECT 
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
--WHERE LOWER(status)='complete'
WHERE UPPER(status)='COMPLETE'
ORDER BY created_at DESC
LIMIT 10;

-- LATIHAN 1 cari yang tidak complete
SELECT 
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
where status != 'Complete'
limit 10;

--- Cara lain untuk konteks latihan 1
SELECT 
  order_id,
  status,
  created_at
FROM `bigquery-public-data.thelook_ecommerce.orders`
where status IN ('Cancelled','Processing', 'Returned', 'Shipped')
limit 10;

-- LATIHAN 2, keluarin order untuk yang pesan lebih dari 2
SELECT 
  order_id,
  status,
  num_of_item
FROM `bigquery-public-data.thelook_ecommerce.orders`
where status = 'Complete' AND num_of_item > 2 
limit 10;

-- LATIHAN 3 order_id, status, created_at dimana created_at dari januari 2025 sampai desember 2025 dan status=complete 
SELECT 
  order_id,
  status,
  created_at
 FROM `bigquery-public-data.thelook_ecommerce.orders`
where status = 'Complete' AND created_at between '2025-01-01' and '2025-12-31'
limit 10;

--cara lain
SELECT
  order_id,
  status,
  created_at,
FROM bigquery-public-data.thelook_ecommerce.orders
--where created_at >= '2025-01-01' and created_at < '2026-01-01' and status = 'Complete'
where created_at >= '2025-01-01' and created_at <= '2025-12-31' and status = 'Complete'
limit 10;