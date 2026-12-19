--- mengambil semua kolom
SELECT * FROM `bigquery-public-data.thelook_ecommerce.orders` LIMIT 1000;

--- mengambil 3 kolom
SELECT
  order_id,
  user_id,
  gender
from `bigquery-public-data.thelook_ecommerce.orders` 
limit 50; 

