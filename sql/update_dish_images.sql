-- 菜品图片路径更新脚本
-- 用途：将数据库中菜品表的图片路径从旧的英文编号格式更新为中文菜名格式
-- 数据库：SQL Server
-- 执行前请确保已备份数据

USE restaurant_db;
GO

-- 查看当前图片路径（可选，用于对比）
SELECT dish_id, dish_name, image FROM tb_dish;
GO

-- 更新菜品图片路径
UPDATE tb_dish SET image = '/images/凉拌黄瓜.webp' WHERE dish_name = '凉拌黄瓜';
UPDATE tb_dish SET image = '/images/口水鸡.webp' WHERE dish_name = '口水鸡';
UPDATE tb_dish SET image = '/images/水煮鱼.webp' WHERE dish_name = '水煮鱼';
UPDATE tb_dish SET image = '/images/红烧肉.webp' WHERE dish_name = '红烧肉';
UPDATE tb_dish SET image = '/images/番茄鸡蛋汤.webp' WHERE dish_name = '番茄鸡蛋汤';
UPDATE tb_dish SET image = '/images/米饭.png' WHERE dish_name = '米饭';
UPDATE tb_dish SET image = '/images/可乐.jpg' WHERE dish_name = '可乐';
UPDATE tb_dish SET image = '/images/提拉米苏.webp' WHERE dish_name = '提拉米苏';
GO

-- 验证更新结果（可选）
SELECT dish_id, dish_name, image FROM tb_dish;
GO

PRINT '菜品图片路径更新完成！';
GO
