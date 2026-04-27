-- CLIENTS
INSERT INTO clients (client_name, email, phone)
VALUES 
('ABC Traders', 'abc@mail.com', '9999999991'),
('XYZ Corp', 'xyz@mail.com', '9999999992');

-- COMMODITIES
INSERT INTO commodities (commodity_name, unit)
VALUES 
('Wheat', 'Kg'),
('Rice', 'Kg');

-- CONTRACTS
INSERT INTO contracts (client_id, date, total_amount, status)
VALUES 
(1, '2026-04-05 08:00:00', 50000, 'OPEN'),
(2, '2026-04-06 09:30:00', 75000, 'PENDING'),
(1, '2026-04-07 10:15:00', 30000, 'CLOSED');

-- CONTRACT ITEMS
INSERT INTO contractItem (contract_id, commodity_id, quantity, price)
VALUES 
(1, 1, 1000, 50),
(1, 2, 500, 60),
(2, 1, 1500, 50),
(3, 2, 700, 60);

-- PAYMENTS
INSERT INTO payments (contract_id, payment_date, amount_paid)
VALUES 
(1, '2026-04-06', 20000),
(1, '2026-04-07', 10000),
(2, '2026-04-08', 30000);

-- INVENTORY RECEIPT
INSERT INTO InventoryReceipt (contract_id, received_date, quantity_received)
VALUES 
(1, '2026-04-06', 800),
(2, '2026-04-07', 1000),
(3, '2026-04-08', 700);