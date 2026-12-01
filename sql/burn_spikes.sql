WITH blocks AS (SELECT block_number, (CAST(base_fee_per_gas AS FLOAT64) * gas_used) / 1e18 AS eth_burned, block_timestamp
FROM `bigquery-public-data.goog_blockchain_ethereum_mainnet_us.blocks`
WHERE block_timestamp >=TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 90 DAY))

,cutoff AS (SELECT APPROX_QUANTILES(eth_burned,100)[OFFSET(95)] AS p95 FROM blocks)

, spikes AS (SELECT DATE(block_timestamp) as day, COUNT(eth_burned) AS spike_blocks FROM blocks CROSS JOIN cutoff
WHERE eth_burned > p95
GROUP BY day)

, daily AS (SELECT DATE(block_timestamp) as day, SUM(CAST(base_fee_per_gas AS FLOAT64) * gas_used) / 1e18 AS eth_burned
FROM `bigquery-public-data.goog_blockchain_ethereum_mainnet_us.blocks`
WHERE block_timestamp >=TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 90 DAY)
GROUP BY day)

SELECT daily.day, eth_burned, COALESCE(spike_blocks,0) AS spike_blocks FROM daily LEFT JOIN spikes ON daily.day = spikes.day
ORDER BY daily.day
