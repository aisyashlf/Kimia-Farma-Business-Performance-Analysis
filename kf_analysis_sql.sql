CREATE OR REPLACE TABLE 
`project-c1d56c5e-7e26-46a7-986.Rakamin_KF_Analytics.kf_analysis` AS
SELECT
  transaction.transaction_id,
  transaction.date,
  transaction.discount_percentage,
  transaction.customer_name,
  transaction.rating AS rating_transaction,
  cabang.branch_id,
  cabang.branch_name,
  cabang.kota,
  cabang.provinsi,
  cabang.rating,
  product.product_id,
  product.product_name,
  product.price,

  CASE
    WHEN product.price <= 50000 then 0.10
    WHEN product.price <= 100000 then 0.15
    WHEN product.price <= 300000 then 0.20
    WHEN product.price <= 500000 then 0.25
    ELSE 0.30
  END AS percentage_gross_laba,

  product.price*(1-transaction.discount_percentage) AS nett_sales,
  
  (product.price*(1-transaction.discount_percentage))* 
  CASE
    WHEN product.price <= 50000 then 0.10
    WHEN product.price <= 100000 then 0.15
    WHEN product.price <= 300000 then 0.20
    WHEN product.price <= 500000 then 0.25
    ELSE 0.30
  END AS nett_profit,


FROM
    `project-c1d56c5e-7e26-46a7-986.Rakamin_KF_Analytics.transaction`
    AS transaction

LEFT JOIN
    `project-c1d56c5e-7e26-46a7-986.Rakamin_KF_Analytics.cabang`
    AS cabang
ON transaction.branch_id = cabang.branch_id

LEFT JOIN
    `project-c1d56c5e-7e26-46a7-986.Rakamin_KF_Analytics.product`
    AS product
ON transaction.product_id = product.product_id;