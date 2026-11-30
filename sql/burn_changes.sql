WITH daily AS(SELECT SUM(CAST(base_fee_per_gas AS FLOAT64) * gas_used) / 1e18 AS eth_burned, DATE(block_timestamp) AS day
FROM `bigquery-public-data.goog_blockchain_ethereum_mainnet_us.blocks`
WHERE block_timestamp >=TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 90 DAY)
GROUP BY day)

SELECT day, eth_burned, LAG(eth_burned) OVER (ORDER BY day) AS prev_burn, (eth_burned - LAG(eth_burned) OVER (ORDER BY day)) / LAG(eth_burned) OVER (ORDER BY day) * 100 AS change_pct, SUM(eth_burned) OVER (ORDER BY day) as total_burned
FROM daily
ORDER BY day

