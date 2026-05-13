-- 餐厅智能点餐管理系统 - 数据库初始化脚本
-- 数据库：SQL Server
-- 创建数据库
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'restaurant_db')
BEGIN
    CREATE DATABASE restaurant_db;
END
GO

USE restaurant_db;
GO

-- 1. 用户表 (tb_user)
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tb_user]') AND type in (N'U'))
BEGIN
    CREATE TABLE tb_user (
        user_id INT IDENTITY(1,1) PRIMARY KEY,    -- 用户ID
        username NVARCHAR(50) NOT NULL UNIQUE,       -- 用户名
        password NVARCHAR(100) NOT NULL,             -- 密码
        phone NVARCHAR(20),                          -- 手机号
        email NVARCHAR(100),                        -- 邮箱
        create_time DATETIME DEFAULT GETDATE(),      -- 注册时间
        user_type INT DEFAULT 1,                    -- 用户类型（1=普通用户，2=会员，3=VIP，0=管理员）
        points INT DEFAULT 0,                       -- 积分
        level INT DEFAULT 1                         -- 等级
    );
    -- 创建索引
    CREATE INDEX idx_username ON tb_user(username);
    CREATE INDEX idx_user_type ON tb_user(user_type);
END
GO

-- 2. 餐桌表 (tb_table)
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tb_table]') AND type in (N'U'))
BEGIN
    CREATE TABLE tb_table (
        table_id INT IDENTITY(1,1) PRIMARY KEY,    -- 餐桌ID
        table_no NVARCHAR(20) NOT NULL UNIQUE,      -- 桌号
        capacity INT NOT NULL,                       -- 容量（人数）
        status INT DEFAULT 0,                        -- 状态（0=空闲，1=占用，2=预定）
        location NVARCHAR(100),                      -- 位置区域
        description NVARCHAR(255)                    -- 描述
    );
    -- 创建索引
    CREATE INDEX idx_table_no ON tb_table(table_no);
    CREATE INDEX idx_status ON tb_table(status);
END
GO

-- 3. 菜品分类表 (tb_category)
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tb_category]') AND type in (N'U'))
BEGIN
    CREATE TABLE tb_category (
        category_id INT IDENTITY(1,1) PRIMARY KEY, -- 分类ID
        category_name NVARCHAR(50) NOT NULL UNIQUE,  -- 分类名称
        description NVARCHAR(255),                   -- 分类描述
        sort_order INT DEFAULT 0                     -- 排序号
    );
    -- 创建索引
    CREATE INDEX idx_category_name ON tb_category(category_name);
    CREATE INDEX idx_sort_order ON tb_category(sort_order);
END
GO

-- 4. 菜品表 (tb_dish)
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tb_dish]') AND type in (N'U'))
BEGIN
    CREATE TABLE tb_dish (
        dish_id INT IDENTITY(1,1) PRIMARY KEY,    -- 菜品ID
        dish_name NVARCHAR(100) NOT NULL,            -- 菜品名称
        category_id INT NOT NULL,                     -- 分类ID（外键）
        price DECIMAL(10,2) NOT NULL,               -- 价格
        description NVARCHAR(500),                    -- 描述
        image NVARCHAR(255),                         -- 图片路径
        status INT DEFAULT 1,                        -- 状态（0=下架，1=上架）
        calories INT,                                -- 热量（千卡）
        protein DECIMAL(10,2),                      -- 蛋白质（克）
        fat DECIMAL(10,2),                          -- 脂肪（克）
        carbohydrate DECIMAL(10,2),                  -- 碳水化合物（克）
        create_time DATETIME DEFAULT GETDATE(),      -- 创建时间
        -- 外键约束
        CONSTRAINT fk_dish_category FOREIGN KEY (category_id) REFERENCES tb_category(category_id)
    );
    -- 创建索引
    CREATE INDEX idx_dish_name ON tb_dish(dish_name);
    CREATE INDEX idx_category_id ON tb_dish(category_id);
    CREATE INDEX idx_status ON tb_dish(status);
END
GO

-- 5. 订单表 (tb_order)
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tb_order]') AND type in (N'U'))
BEGIN
    CREATE TABLE tb_order (
        order_id INT IDENTITY(1,1) PRIMARY KEY,    -- 订单ID
        user_id INT NOT NULL,                        -- 用户ID（外键）
        table_id INT,                                -- 餐桌ID（外键）
        order_status INT DEFAULT 0,                   -- 订单状态（0=待支付，1=已支付，2=已完成，3=已取消，4=已退款）
        total_amount DECIMAL(10,2) NOT NULL,         -- 总金额
        create_time DATETIME DEFAULT GETDATE(),      -- 创建时间
        payment_method INT,                          -- 支付方式（1=现金，2=微信，3=支付宝，4=银行卡）
        pay_time DATETIME,                           -- 支付时间
        remark NVARCHAR(500)                         -- 备注
        -- 外键约束
        CONSTRAINT fk_order_user FOREIGN KEY (user_id) REFERENCES tb_user(user_id),
        CONSTRAINT fk_order_table FOREIGN KEY (table_id) REFERENCES tb_table(table_id)
    );
    -- 创建索引
    CREATE INDEX idx_user_id ON tb_order(user_id);
    CREATE INDEX idx_table_id ON tb_order(table_id);
    CREATE INDEX idx_order_status ON tb_order(order_status);
    CREATE INDEX idx_create_time ON tb_order(create_time);
END
GO

-- 6. 订单详情表 (tb_order_detail)
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tb_order_detail]') AND type in (N'U'))
BEGIN
    CREATE TABLE tb_order_detail (
        detail_id INT IDENTITY(1,1) PRIMARY KEY,  -- 详情ID
        order_id INT NOT NULL,                        -- 订单ID（外键）
        dish_id INT NOT NULL,                         -- 菜品ID（外键）
        quantity INT NOT NULL,                         -- 数量
        unit_price DECIMAL(10,2) NOT NULL,           -- 单价
        subtotal DECIMAL(10,2) NOT NULL,             -- 小计
        -- 外键约束
        CONSTRAINT fk_detail_order FOREIGN KEY (order_id) REFERENCES tb_order(order_id),
        CONSTRAINT fk_detail_dish FOREIGN KEY (dish_id) REFERENCES tb_dish(dish_id)
    );
    -- 创建索引
    CREATE INDEX idx_order_id ON tb_order_detail(order_id);
    CREATE INDEX idx_dish_id ON tb_order_detail(dish_id);
END
GO

-- 7. 会员积分记录表 (tb_points)
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tb_points]') AND type in (N'U'))
BEGIN
    CREATE TABLE tb_points (
        record_id INT IDENTITY(1,1) PRIMARY KEY,   -- 记录ID
        user_id INT NOT NULL,                        -- 用户ID（外键）
        points_change INT NOT NULL,                  -- 积分变动（正=增加，负=减少）
        change_type INT NOT NULL,                     -- 变动类型（1=消费获得，2=签到获得，3=积分抵扣，4=积分兑换）
        record_time DATETIME DEFAULT GETDATE(),      -- 记录时间
        remark NVARCHAR(255)                         -- 备注
        -- 外键约束
        CONSTRAINT fk_points_user FOREIGN KEY (user_id) REFERENCES tb_user(user_id)
    );
    -- 创建索引
    CREATE INDEX idx_user_id ON tb_points(user_id);
    CREATE INDEX idx_record_time ON tb_points(record_time);
END
GO

-- 8. 推荐日志表 (tb_recommend_log)
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[tb_recommend_log]') AND type in (N'U'))
BEGIN
    CREATE TABLE tb_recommend_log (
        log_id INT IDENTITY(1,1) PRIMARY KEY,     -- 日志ID
        user_id INT NOT NULL,                        -- 用户ID（外键）
        dish_id INT NOT NULL,                         -- 推荐菜品ID（外键）
        click_status INT DEFAULT 0,                  -- 点击状态（0=未点击，1=已点击）
        create_time DATETIME DEFAULT GETDATE()       -- 创建时间
        -- 外键约束
        CONSTRAINT fk_log_user FOREIGN KEY (user_id) REFERENCES tb_user(user_id),
        CONSTRAINT fk_log_dish FOREIGN KEY (dish_id) REFERENCES tb_dish(dish_id)
    );
    -- 创建索引
    CREATE INDEX idx_user_id ON tb_recommend_log(user_id);
    CREATE INDEX idx_dish_id ON tb_recommend_log(dish_id);
    CREATE INDEX idx_create_time ON tb_recommend_log(create_time);
END
GO

PRINT '数据库和表创建完成！';
