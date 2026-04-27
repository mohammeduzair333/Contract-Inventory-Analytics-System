-- CLIENTS
CREATE TABLE clients (
    client_id INT PRIMARY KEY AUTO_INCREMENT,
    client_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    created_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- COMMODITIES
CREATE TABLE commodities (
    commodity_id INT PRIMARY KEY AUTO_INCREMENT,
    commodity_name VARCHAR(100) NOT NULL,
    unit VARCHAR(50) NOT NULL
);

-- CONTRACTS
CREATE TABLE contracts (
    contract_id INT PRIMARY KEY AUTO_INCREMENT,
    client_id INT,
    date DATETIME,
    total_amount DECIMAL(12,2),
    status VARCHAR(50),
    FOREIGN KEY (client_id) REFERENCES clients(client_id)
);

-- CONTRACT ITEMS (Composite PK)
CREATE TABLE contractItem (
    contract_id INT,
    commodity_id INT,
    quantity DECIMAL(12,2),
    price DECIMAL(12,2),
    PRIMARY KEY (contract_id, commodity_id),
    FOREIGN KEY (contract_id) REFERENCES contracts(contract_id),
    FOREIGN KEY (commodity_id) REFERENCES commodities(commodity_id)
);

-- PAYMENTS
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    contract_id INT,
    payment_date DATETIME,
    amount_paid DECIMAL(12,2),
    FOREIGN KEY (contract_id) REFERENCES contracts(contract_id)
);

-- INVENTORY RECEIPT
CREATE TABLE InventoryReceipt (
    inventoryReceipt_id INT PRIMARY KEY AUTO_INCREMENT,
    contract_id INT,
    received_date DATETIME,
    quantity_received DECIMAL(12,2),
    FOREIGN KEY (contract_id) REFERENCES contracts(contract_id)
);