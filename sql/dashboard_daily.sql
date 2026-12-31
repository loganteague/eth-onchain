WITH daily AS(SELECT DATE(block_timestamp) as day,
       COUNT(block_number) as blocks,
       SUM(gas_used) / SUM(gas_limit) * 100 as pct_full,
       AVG(base_fee_per_gas) / 1e9 as avg_base_fee_gwei,
       SUM(CAST(base_fee_per_gas AS FLOAT64) * gas_used) / 1e18 AS eth_burned
FROM `bigquery-public-data.goog_blockchain_ethereum_mainnet_us.blocks`
WHERE block_timestamp >= TIMESTAMP(DATE_SUB(CURRENT_DATE(), INTERVAL 96 DAY))
  AND block_timestamp <  TIMESTAMP(CURRENT_DATE())
GROUP BY day),

averaged AS(SELECT *, AVG(eth_burned) OVER (ORDER BY day ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS burn_7d
FROM daily)

SELECT * 
FROM averaged
WHERE day >= DATE_SUB(CURRENT_DATE(), INTERVAL 90 DAY)
ORDER BY day
