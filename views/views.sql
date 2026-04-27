CREATE VIEW vw_contract_summary AS
SELECT 
    c.contract_id,
    cl.client_name,
    c.total_amount,
    IFNULL(SUM(p.amount_paid),0) AS paid,
    c.total_amount - IFNULL(SUM(p.amount_paid),0) AS outstanding
FROM contracts c
JOIN clients cl ON c.client_id = cl.client_id
LEFT JOIN payments p ON c.contract_id = p.contract_id
GROUP BY c.contract_id;