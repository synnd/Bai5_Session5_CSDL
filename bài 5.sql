-- dùng case when để tạo cột ảo xếp hạng
-- xử lí null 
-- nếu total_ordres = null thì cột chưa có dữ liệu
-- cách xử lí sẽ ép null về làm 'Khách mới'

-- code hoàn chỉnh
SELECT full_name AS Ten_Khach_Hang,
   CASE
    WHEN total_orders IS NULL THEN 'Khách mới'
    WHEN total_orders > 500 THEN 'Kim Cương'
    WHEN total_orders BETWEEN 100 AND 500 THEN 'Vàng'
    ELSE 'Bạc'
	END as Xep_Hang
FROM Users;