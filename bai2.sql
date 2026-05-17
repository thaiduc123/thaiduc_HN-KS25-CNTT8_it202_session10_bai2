USE rikkei_clinic_db;
-- 1. Kiểm tra Execution Plan trước khi tạo INDEX
EXPLAIN
SELECT patient_id, full_name, age, room_number
FROM patients
WHERE full_name = 'Tran Thi B';
-- Kết quả:
-- type = ALL
-- rows = số lượng toàn bộ bản ghi trong bảng
-- MySQL đang Full Table Scan
-- 2. Tạo INDEX tối ưu tìm kiếm theo tên bệnh nhân
CREATE INDEX idx_patient_name
ON patients(full_name);
-- 3. Kiểm tra lại Execution Plan sau khi tạo INDEX
EXPLAIN
SELECT patient_id, full_name, age, room_number
FROM patients
WHERE full_name = 'Tran Thi B';
-- Kết quả sau tối ưu:
-- type = ref
-- rows = giảm mạnh (chỉ quét các dòng liên quan)
-- MySQL đã sử dụng INDEX idx_patient_name
-- Truy vấn không còn Full Table Scan
-- tốc độ tìm kiếm được cải thiện đáng kể