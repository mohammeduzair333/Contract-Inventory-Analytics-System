-- Top clients by revenue
SELECT client_id, SUM(total_amount) AS revenue
FROM contracts
GROUP BY client_id
ORDER BY revenue DESC;

-- Pending contracts
SELECT * 
FROM contracts
WHERE status = 'PENDING';

-- Inventory vs Ordered
SELECT 
    c.contract_id,
    SUM(ci.quantity) AS ordered,
    SUM(ir.quantity_received) AS received
FROM contractItem ci
JOIN contracts c ON ci.contract_id = c.contract_id
LEFT JOIN InventoryReceipt ir ON c.contract_id = ir.contract_id
GROUP BY c.contract_id;