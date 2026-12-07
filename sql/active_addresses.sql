SELECT DATE(block_timestamp) as day, COUNT(transaction_hash) as transactions, COUNT(DISTINCT from_address)as active_senders
FROM `bigquery-public-data.goog_blockchain_ethereum_mainnet_us.transactions`
WHERE block_timestamp >= TIMESTAMP(DATE_SUB(CURRENT_DATE(), INTERVAL 30 DAY)) AND block_timestamp < TIMESTAMP(CURRENT_DATE())
GROUP BY day
ORDER BY day