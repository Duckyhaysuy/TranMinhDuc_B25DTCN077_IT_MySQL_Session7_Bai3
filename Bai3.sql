CREATE TABLE Students (
    id INT PRIMARY KEY,
    email VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(15, 2),
    payment_date DATETIME,
    -- Quan trọng: Index này giúp NOT EXISTS tìm kiếm trong chớp mắt
    INDEX idx_student_date (student_id, payment_date)
);

SELECT s.id, s.email, s.full_name
FROM Students AS s
WHERE NOT EXISTS (
	SELECT 1 
	FROM Payments AS p 
	WHERE p.student_id = s.id 
	AND p.payment_date BETWEEN '2024-01-01 00:00:00' AND '2024-12-31 23:59:59'
    );
    
    -- Nên dùng WHERE NOT EXISTS (...) vì code nhanh hơn, tốn ít bộ nhớ hơn và không bao giờ sai logic.