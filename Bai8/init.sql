-- Tạo bảng nhan_vien
CREATE TABLE IF NOT EXISTS nhan_vien (
    id SERIAL PRIMARY KEY,
    ten VARCHAR(100) NOT NULL,
    vi_tri VARCHAR(50)
);

-- Thêm dữ liệu mẫu
INSERT INTO nhan_vien (ten, vi_tri) 
VALUES 
    ('Nguyen Van A', 'Developer'), 
    ('Tran Thi B', 'Designer');