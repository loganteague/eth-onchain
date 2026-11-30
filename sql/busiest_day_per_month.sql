WITH daily AS(SELECT SUM(CAST(base_fee_per_gas AS FLOAT64) * gas_used) / 1e18 AS eth_burned, DATE(block_timestamp) AS day
FROM `bigquery-public-data.goog_blockchain_ethereum_mainnet_us.blocks`
WHERE block_timestamp >=TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 365 DAY)
GROUP BY day)

,ranked AS(SELECT day, eth_burned, DATE_TRUNC(DATE(day), MONTH) as month, RANK() OVER (PARTITION BY DATE_TRUNC(DATE(day), MONTH) ORDER BY eth_burned DESC) as rnk 
FROM daily
ORDER BY month, rnk)

SELECT month, day, eth_burned 
FROM ranked
WHERE rnk = 1
ORDER BY month