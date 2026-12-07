SELECT to_address, COUNT(transaction_hash) AS tx_count
FROM `bigquery-public-data.goog_blockchain_ethereum_mainnet_us.transactions`
WHERE block_timestamp >= TIMESTAMP(DATE_SUB(CURRENT_DATE(), INTERVAL 7 DAY)) AND block_timestamp < TIMESTAMP(CURRENT_DATE()) AND to_address IS NOT NULL
GROUP BY to_address
ORDER BY tx_count DESC
LIMIT 10