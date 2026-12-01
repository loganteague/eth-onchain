WITH blocks AS (SELECT block_number, (CAST(base_fee_per_gas AS FLOAT64) * gas_used) / 1e18 AS eth_burned, block_timestamp
FROM `bigquery-public-data.goog_blockchain_ethereum_mainnet_us.blocks`
WHERE block_timestamp >=TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 90 DAY))

,med AS(SELECT APPROX_QUANTILES(eth_burned, 2)[OFFSET(1)] AS median FROM blocks)

,dist AS(SELECT ABS(eth_burned - median) AS distance FROM blocks CROSS JOIN med)

SELECT APPROX_QUANTILES(eth_burned,100)[OFFSET(5)] AS p5, APPROX_QUANTILES(eth_burned,100)[OFFSET(50)] AS p50, APPROX_QUANTILES(eth_burned,100)[OFFSET(90)] AS p90, APPROX_QUANTILES(eth_burned,100)[OFFSET(95)] AS p95, APPROX_QUANTILES(eth_burned,100)[OFFSET(99)] AS p99, MAX(eth_burned) AS biggest FROM blocks
LIMIT 5

