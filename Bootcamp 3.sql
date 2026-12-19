---total orders adjustable,AS untuk penamaan kolom 
SELECT COUNT (*) AS total_orders
FROM `bigquery-public-data.thelook_ecommerce.orders`;

SELECT COUNT (num_of_item) AS total_orders
FROM `bigquery-public-data.thelook_ecommerce.orders`; 

SELECT SUM (num_of_item) AS total_items
FROM `bigquery-public-data.thelook_ecommerce.orders`;

SELECT AVG (num_of_item) AS rata_rata_order
FROM `bigquery-public-data.thelook_ecommerce.orders`;

SELECT 
  MIN (num_of_item) AS min_items,
  MAX (num_of_item) AS max_items,
FROM `bigquery-public-data.thelook_ecommerce.orders`;

SELECT SUM (num_of_item) AS total_items, AVG (num_of_item) AS rata_rata_order 
FROM `bigquery-public-data.thelook_ecommerce.orders`;

--summary 
SELECT
  COUNT (num_of_item) AS total_orders,
  SUM (num_of_item) AS total_items,
  ROUND (AVG (num_of_item),1) AS rata_rata_order,
  MIN (num_of_item) AS min_items,
  MAX (num_of_item) AS max_items,
FROM `bigquery-public-data.thelook_ecommerce.orders`;



SELECT
  gender,
  COUNT (*) AS total_orders,
  SUM (num_of_item) AS total_items,
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY gender;


SELECT
  status,
  COUNT (*) AS total_orders,
  AVG (num_of_item) AS rata_rata,
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status;

--- 
SELECT
  status,
  gender,
  COUNT (*) AS total_orders,
  AVG (num_of_item) AS rata_rata,
FROM `bigquery-public-data.thelook_ecommerce.orders`
GROUP BY status,gender;

---PR
SELECT
  COUNT (*) AS total_orders,
  SUM (num_of_item) AS total_items,
  ROUND (AVG(num_of_item),2) AS avg_items,
  MIN (num_of_item) AS min_items,
  MAX (num_of_item) AS max_items,
FROM `bigquery-public-data.thelook_ecommerce.orders`  


