SELECT 
    cl.client_name,
    SUM(c.total_amount) AS total_contract,
    IFNULL(SUM(p.total_paid), 0) AS total_paid,
    SUM(c.total_amount) - IFNULL(SUM(p.total_paid), 0) AS outstanding
FROM clients cl
JOIN contracts c 
    ON cl.client_id = c.client_id
LEFT JOIN (
    SELECT contract_id, SUM(amount_paid) AS total_paid
    FROM payments
    GROUP BY contract_id
) p 
    ON c.contract_id = p.contract_id
GROUP BY cl.client_id;