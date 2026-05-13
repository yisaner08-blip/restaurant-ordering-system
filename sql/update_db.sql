-- 餐厅智能点餐管理系统 - 数据库更新脚本
-- 功能：添加缺失的字段（order_no, dish_name）
-- 数据库：SQL Server
-- 执行前请确认已备份数据

USE restaurant_db;
GO

-- 1. 为tb_order表添加order_no字段
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[tb_order]') AND name = 'order_no')
BEGIN
    ALTER TABLE tb_order ADD order_no NVARCHAR(50) UNIQUE;
    PRINT '已为tb_order表添加order_no字段';
END
ELSE
BEGIN
    PRINT 'tb_order表的order_no字段已存在';
END
GO

-- 2. 为tb_order_detail表添加dish_name字段
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[tb_order_detail]') AND name = 'dish_name')
BEGIN
    ALTER TABLE tb_order_detail ADD dish_name NVARCHAR(100);
    PRINT '已为tb_order_detail表添加dish_name字段';
END
ELSE
BEGIN
    PRINT 'tb_order_detail表的dish_name字段已存在';
END
GO

-- 3. 可选：更新现有订单的order_no字段（根据order_id生成）
-- 如果需要为现有数据生成order_no，可以执行以下语句
/*
UPDATE tb_order 
SET order_no = 'ORD' + RIGHT('000000' + CAST(order_id AS NVARCHAR), 6)
WHERE order_no IS NULL;
*/

-- 4. 可选：更新现有订单详情的dish_name字段（从tb_dish表获取）
-- 如果需要为现有数据填充dish_name，可以执行以下语句
/*
UPDATE od
SET od.dish_name = d.dish_name
FROM tb_order_detail od
INNER JOIN tb_dish d ON od.dish_id = d.dish_id
WHERE od.dish_name IS NULL;
*/

-- 5. 更新菜品图片路径（如果现有数据使用的是旧路径）
UPDATE tb_dish SET image = '/images/凉拌黄瓜.webp' WHERE dish_name = '凉拌黄瓜';
UPDATE tb_dish SET image = '/images/口水鸡.webp' WHERE dish_name = '口水鸡';
UPDATE tb_dish SET image = '/images/水煮鱼.webp' WHERE dish_name = '水煮鱼';
UPDATE tb_dish SET image = '/images/红烧肉.webp' WHERE dish_name = '红烧肉';
UPDATE tb_dish SET image = '/images/番茄鸡蛋汤.webp' WHERE dish_name = '番茄鸡蛋汤';
UPDATE tb_dish SET image = '/images/米饭.png' WHERE dish_name = '米饭';
UPDATE tb_dish SET image = '/images/可乐.jpg' WHERE dish_name = '可乐';
UPDATE tb_dish SET image = '/images/提拉米苏.webp' WHERE dish_name = '提拉米苏';
PRINT '菜品图片路径已更新！';
GO

PRINT '数据库更新完成！';
GO
