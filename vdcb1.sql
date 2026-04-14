-- Sai lệch tiền (price decimal(18,2)):
-- Chỉ lưu 2 số thập phân → bị làm tròn khi tính toán → lệch tiền tích lũy
-- => Dùng decimal(18,5)

-- Lãng phí bộ nhớ (varchar(255)):
-- Tên sản phẩm ngắn nhưng cấp phát quá lớn → tốn RAM + index
-- => Giảm xuống varchar(100)

-- Hiệu năng kém (text):
-- Không cần thiết nếu mô tả ngắn → tốn I/O
-- => Dùng varchar(500)
create database vdcb1;
use vdcb1;
create table product (
	id int primary key,
    product_name varchar(100),
    price decimal(18,5),
    description varchar(500)
);