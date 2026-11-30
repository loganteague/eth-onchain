SELECT block_timestamp AS block_time, block_number, gas_used / gas_limit * 100 as pct_full, base_fee_per_gas / 1e9 as base_fee_gwei, LAG(base_fee_per_gas / 1e9) OVER (ORDER BY block_number) AS prev_fee_gwei, ((base_fee_per_gas / 1e9 - LAG(base_fee_per_gas / 1e9) OVER (ORDER BY block_number)) / LAG(base_fee_per_gas / 1e9) OVER (ORDER BY block_number) * 100 )  AS fee_change_pct
FROM `bigquery-public-data.goog_blockchain_ethereum_mainnet_us.blocks`
WHERE block_timestamp >= TIMESTAMP('2026-10-29 19:00:00')
  AND block_timestamp <  TIMESTAMP('2026-10-30 00:00:00')
ORDER BY block_number