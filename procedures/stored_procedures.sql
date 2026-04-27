DELIMITER $$

CREATE PROCEDURE get_high_risk_clients(IN threshold DECIMAL(10,2))
BEGIN
    SELECT 
        client_name,
        SUM(total_amount) AS total_contract,
        SUM(outstanding) AS total_outstanding
    FROM vw_contract_summary
    GROUP BY client_name
    HAVING total_outstanding > threshold;
END $$

DELIMITER ;