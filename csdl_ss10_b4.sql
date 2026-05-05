drop database if exists patients_system;
create database patients_system;
USE patients_system;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES 
('Paracetamol', 'BATCH-001', '2025-12-01', 100),
('Antibiotic', 'BATCH-002', '2026-05-20', 50),
('Vitamin C', 'BATCH-003', '2024-11-15', 200),
('Paracetamol', 'BATCH-004', '2024-10-10', 80);

CREATE INDEX idx_drug_expiry ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

-- trường hợp bị chậm
EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name LIKE '%Para%' AND Expiry_Date < '2025-12-31';

-- khi đã tối ưu like
EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name LIKE 'Para%' AND Expiry_Date < '2025-12-31';

-- khi dùng LIKE '%Para%' thì sẽ không dùng được index idx_drug_expiry bởi nó sẽ sắp xếp dữ liều từ trái sang phải. nếu để % ở đầu thì nó sẽ không biết từ đầu là gì và phải lật từng trang để tìm nên bỏ % ở đầu đi
