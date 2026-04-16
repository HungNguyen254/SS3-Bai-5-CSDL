-- sử dụng ràng buộc not null và check để khách hàng ko nhập dữ liệu "rác"
-- nếu khách hàng bấm add to cart đúng mặt hàng đã có sẵn trong giỏ thì sẽ thêm số lượng mặt hàng đó +1
CREATE TABLE CART_ITEMS (
CartItemID INT PRIMARY KEY auto_increment,
UserID INT, -- ID của người mua hàng
ProductID INT, -- ID sản phẩm
Quantity INT check (Quantity > 0), -- Số lượng
AddedDate DATETIME default (getdate())

);
insert into CART_ITEMS (UserID,ProductID,Quantity,AddedDate)
value('1','Sữa','3','2026-04-16'),
('2','Bánh','6','2026-04-17');
select * from CART_ITEMS;
Update CART_ITEMS
set Quantity = '4'
where UserID = 1;
delete from CART_ITEMS
where userid = 2;