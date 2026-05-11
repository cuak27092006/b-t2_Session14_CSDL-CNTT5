-- PHẦN A:
-- Việc bệnh nhân bị mất khỏi cả giường cũ và giường mới
-- đã vi phạm tính Atomicity trong ACID.
-- Vì giao dịch không được thực hiện trọn vẹn:
-- hoặc phải hoàn thành cả 2 bước,
-- hoặc phải hoàn tác toàn bộ nếu có lỗi.

-- PHẦN B:
USE RikkeiClinicDB;
DROP PROCEDURE IF EXISTS TransferBed;

DELIMITER $$

CREATE PROCEDURE TransferBed(
IN p_patient_id INT,
IN p_old_bed_id INT,
IN p_new_bed_id INT
)
BEGIN


-- Nếu có lỗi thì rollback
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
    ROLLBACK;
END;

START TRANSACTION;

-- Giải phóng giường cũ
UPDATE Beds
SET patient_id = NULL
WHERE bed_id = p_old_bed_id;

-- Gán bệnh nhân vào giường mới
UPDATE Beds
SET patient_id = p_patient_id
WHERE bed_id = p_new_bed_id;

COMMIT;


END $$

DELIMITER ;


CALL TransferBed(1, 101, 201);

SELECT * FROM Beds;
