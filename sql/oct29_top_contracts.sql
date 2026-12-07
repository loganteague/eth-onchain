SELECT to_address, COUNT(transaction_hash) AS tx_count
FROM `bigquery-public-data.goog_blockchain_ethereum_mainnet_us.transactions`
WHERE block_timestamp >= TIMESTAMP('2026-10-29 20:30:00') AND block_timestamp < TIMESTAMP('2026-10-29 21:30:00') AND to_address IS NOT NULL
GROUP BY to_address
ORDER BY tx_count DESC
LIMIT 10