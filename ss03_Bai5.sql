create database cntt8_ss03;
use cntt8_ss03;
-- Phân tích
/*
	-Xử lí bẫy dữ liệu: + Khi khách cố tình nhập số lượng là số âm thì ta sẽ sử dụng lệnh check để ngăn chặn việc nhập thành công
						+ Khi khách bấm vào 1 mặt hàng đã có sẵn và nhấn 'Add to cart' thì ta sẽ tăng số lượng của mặt hàng đó lên
*/
CREATE TABLE Cart_items (
CartItemID INT PRIMARY KEY AUTO_INCREMENT,
UserID INT,
ProductID INT,
Quantity INT,
AddedDate DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
-- Chức năng Add to card
insert into Cart_items (UserID, ProductID, Quantity, AddedDate) values
(1, 101, 1, now())
on duplicate key update
Quantity = Quantity + values(Quantity);
-- Chức năng view_carts
select ProductID, Quantity, AddedDate from Cart_items where CartItemID = 1;
-- Chức năng update quantity
update Cart_items set Quantity = 5 where CartItemID = 1 and ProductID = 101 and Quantity > 0;
-- Chức năng remove item
delete from Cart_items where CartItemID = 1 and ProductID = 101; 