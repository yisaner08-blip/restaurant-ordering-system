# 餐厅智能点餐管理系统

## 项目简介
这是一个基于SSM框架（Spring + Spring MVC + MyBatis）的餐厅智能点餐管理系统，使用SQL Server数据库。系统包含用户管理、菜品管理、订单管理、餐桌管理、会员积分、智能推荐等功能，并具备营养分析、数据可视化等创新功能。

## 技术栈
- **后端框架**：Spring 5.3.30 + Spring MVC + MyBatis 3.5.13
- **数据库**：SQL Server 2022
- **前端**：JSP + Bootstrap 3.3.7 + jQuery + ECharts 5.4.3
- **服务器**：Tomcat 9.x
- **构建工具**：Maven 3.x
- **JDK版本**：1.8

## 项目结构
```
restaurant-ordering-system/
├── src/main/java/com/restaurant/
│   ├── controller/          # 控制器
│   │   ├── UserController.java
│   │   ├── TableController.java
│   │   ├── DishController.java
│   │   ├── OrderController.java
│   │   ├── PointsController.java
│   │   ├── LotteryController.java
│   │   └── SignInController.java
│   ├── service/            # 服务接口
│   │   ├── impl/          # 服务实现类
│   │   ├── UserService.java
│   │   ├── TableService.java
│   │   ├── CategoryService.java
│   │   ├── DishService.java
│   │   ├── OrderService.java
│   │   ├── PointsService.java
│   │   └── RecommendLogService.java
│   ├── dao/               # Mapper接口
│   │   ├── UserMapper.java
│   │   ├── TableMapper.java
│   │   ├── CategoryMapper.java
│   │   ├── DishMapper.java
│   │   ├── OrderMapper.java
│   │   ├── OrderDetailMapper.java
│   │   ├── PointsMapper.java
│   │   └── RecommendLogMapper.java
│   └── entity/            # 实体类
│       ├── User.java
│       ├── Table.java
│       ├── Category.java
│       ├── Dish.java
│       ├── Order.java
│       ├── OrderDetail.java
│       ├── Points.java
│       └── RecommendLog.java
├── src/main/resources/
│   ├── mapper/            # Mapper XML文件
│   │   ├── UserMapper.xml
│   │   ├── TableMapper.xml
│   │   ├── CategoryMapper.xml
│   │   ├── DishMapper.xml
│   │   ├── OrderMapper.xml
│   │   ├── OrderDetailMapper.xml
│   │   ├── PointsMapper.xml
│   │   └── RecommendLogMapper.xml
│   ├── applicationContext.xml
│   ├── spring-mvc.xml
│   ├── mybatis-config.xml
│   ├── db.properties
│   └── log4j.properties
├── src/main/webapp/
│   ├── WEB-INF/
│   │   ├── web.xml
│   │   └── views/        # JSP页面
│   │       ├── index.jsp
│   │       ├── user/
│   │       ├── dish/
│   │       ├── table/
│   │       ├── order/
│   │       ├── points/
│   │       ├── lottery/
│   │       └── admin/
│   ├── css/               # 样式文件
│   └── images/            # 图片资源
└── pom.xml
```

## 数据库初始化步骤

### 1. 创建数据库
打开SQL Server Management Studio，执行以下SQL：
```sql
CREATE DATABASE restaurant_db;
GO

USE restaurant_db;
GO
```

### 2. 执行初始化脚本
在SQL Server Management Studio中，打开并执行以下文件：
```
sql/init_db.sql
```

这将创建以下8张表：
- `tb_user` - 用户表
- `tb_table` - 餐桌表
- `tb_category` - 菜品分类表
- `tb_dish` - 菜品表
- `tb_order` - 订单表
- `tb_order_detail` - 订单详情表
- `tb_points` - 会员积分记录表
- `tb_recommend_log` - 推荐日志表

### 3. 插入测试数据
执行以下文件：
```
sql/test_data.sql
```

### 4. 配置数据库连接
编辑 `src/main/resources/db.properties` 文件，修改数据库连接信息：
```properties
jdbc.url=jdbc:sqlserver://localhost:1433;DatabaseName=restaurant_db
jdbc.username=sa
jdbc.password=你的密码
```

## 在IntelliJ IDEA中运行项目

### 1. 导入项目
1. 打开IntelliJ IDEA
2. 选择 `File` -> `Open`
3. 选择项目根目录 `restaurant-ordering-system`
4. 等待Maven自动导入依赖

### 2. 配置Tomcat
1. 点击 `Run` -> `Edit Configurations`
2. 点击 `+` -> 选择 `Tomcat Server` -> `Local`
3. 配置Tomcat路径
4. 在 `Deployment` 标签页，点击 `+` -> `Artifact`
5. 选择 `restaurant-ordering-system:war exploded`
6. 设置 `Application context` 为 `/`

### 3. 下载SQL Server JDBC驱动
在 `pom.xml` 中已配置，Maven会自动下载。

如果下载失败，可以手动下载并安装：
```bash
mvn install:install-file -Dfile=sqljdbc4.jar -DgroupId=com.microsoft.sqlserver -DartifactId=sqljdbc4 -Dversion=4.0 -Dpackaging=jar
```

### 4. 运行项目
1. 点击运行按钮启动Tomcat
2. 在浏览器中访问：`http://localhost:8080/`

## 功能说明

### 前台功能
1. **用户注册/登录**
   - 访问：`/user/login` 或 `/user/register`
   - 支持会员注册，普通用户和VIP用户

2. **浏览菜品**
   - 访问：`/dish/list`
   - 支持分类筛选和关键词搜索
   - 查看菜品详情和营养信息

3. **营养分析（创新功能）**
   - 访问：`/dish/nutrition`
   - 根据热量范围筛选菜品
   - 显示菜品营养成分（热量、蛋白质、脂肪、碳水）

4. **桌位状态可视化（创新功能）**
   - 访问：`/table/list`
   - 可视化展示桌位状态（空闲/占用/预订）
   - 支持选择桌位点餐

5. **点餐**
   - 先选择桌位：`/table/list`
   - 然后点餐：`/order/create?tableId=1`
   - 支持添加多个菜品和数量

6. **订单管理**
   - 我的订单：`/order/my`
   - 订单详情：`/order/detail?id=1`
   - 支持支付、取消、完成订单

7. **会员积分系统**
   - 消费获得积分
   - 访问：`/points/my`
   - 查看积分记录和等级

8. **签到功能（创新功能）**
   - 访问：`/signin`
   - 每日签到获得积分

9. **抽奖功能（创新功能）**
   - 访问：`/lottery`
   - 使用积分参与抽奖

### 后台功能（需要管理员账号）
1. **后台首页**
   - 访问：`/admin/index`
   - 需要管理员权限

2. **菜品管理**
   - 菜品列表：`/dish/admin/list`
   - 支持分页显示（每页10条）
   - 支持多条件搜索（菜品名称、分类、状态）
   - 支持批量操作（批量删除、批量上架/下架）
   - 添加菜品：`/dish/admin/add`
   - 编辑菜品：`/dish/admin/edit?id=1`

3. **餐桌管理**
   - 餐桌列表：`/table/admin/list`
   - 添加餐桌：`/table/admin/add`
   - 编辑餐桌：`/table/admin/edit?id=1`
   - 更新餐桌状态

4. **订单管理**
   - 订单列表：`/order/admin/list`
   - 支持分页显示（每页10条）
   - 支持多条件搜索（订单号、状态、时间范围）
   - 支持批量操作（批量删除、批量完成/取消）
   - 更新订单状态（待支付/已支付/已完成/已取消/已退款）
   - 订单详情：`/order/detail?id=1`

5. **数据统计（创新功能）**
   - 访问：`/admin/statistics`
   - 使用ECharts展示订单趋势、菜品排行等
   - 营收统计、桌位使用率分析

## 测试账号
执行 `test_data.sql` 后会创建以下测试账号：

| 用户名 | 密码 | 角色 | 说明 |
|--------|------|------|------|
| admin | 123456 | 管理员 | 拥有所有权限 |
| user1 | 123456 | 普通用户 | 基本点餐功能 |
| user2 | 123456 | 普通用户 | 基本点餐功能 |
| vip1 | 123456 | VIP用户 | 享受折扣优惠 |
| vip2 | 123456 | VIP用户 | 享受折扣优惠 |

## 创新功能说明
1. **可视化桌位状态管理**
   - 使用CSS和JavaScript实现桌位可视化
   - 不同颜色表示不同状态（空闲/占用/预订）

2. **智能推荐系统**
   - 基于用户点餐历史推荐菜品
   - 在首页展示热门菜品

3. **营养分析与健康建议**
   - 每道菜显示营养成分（热量、蛋白质、脂肪、碳水）
   - 可根据营养需求筛选菜品

4. **数据统计可视化**
   - 使用ECharts展示订单趋势、菜品销量排行
   - 桌位使用率饼图、营收统计柱状图

5. **会员积分系统**
   - 积分等级制度（普通会员、银卡会员、金卡会员、钻石会员）
   - 积分记录表，记录每次积分变动

6. **每日签到功能**
   - 每日签到获得积分
   - 连续签到奖励更多积分

7. **抽奖功能**
   - 使用积分参与抽奖
   - 获得优惠券或折扣

## 分页与批量操作功能详解

### 菜品管理
- **分页功能**：支持分页显示，每页10条记录，显示总页数和总记录数
- **多条件搜索**：支持按菜品名称（模糊搜索）、分类、状态（上架/下架）进行筛选
- **批量删除**：支持勾选多个菜品，一键批量删除
- **批量更新状态**：支持批量上架或下架菜品

### 订单管理
- **分页功能**：支持分页显示，每页10条记录，显示总页数和总记录数
- **多条件搜索**：支持按订单号（模糊搜索）、订单状态、创建时间范围进行筛选
- **批量删除**：支持勾选多个订单，一键批量删除（同时删除订单详情）
- **批量更新状态**：支持批量标记订单为已完成或已取消

## 下一步需要做的事情
1. **完善Service和Controller**
   - 补充PointsService和RecommendLogService
   - 实现智能推荐算法

2. **测试所有功能**
   - 确保注册、登录、点餐、支付等流程正常运行
   - 测试分页和批量操作功能

3. **美化前端页面**
   - 添加更多CSS样式
   - 优化用户体验

4. **编写项目文档**
   - 按模板要求编写实验报告
   - 制作讲解PPT

## 常见问题

### 1. SQL Server连接失败
- 确保SQL Server已启动
- 确保已启用TCP/IP协议（SQL Server配置管理器）
- 确保已启用SQL Server身份验证模式
- 检查防火墙设置

### 2. Maven依赖下载失败
- 检查网络连接
- 配置Maven镜像源（阿里云镜像）

### 3. JSP页面报错
- 检查JSTL依赖是否已添加
- 确保JSP页面顶部已导入JSTL标签库

### 4. MyBatis XML文件解析错误
- 确保SQL中的`<`和`>`符号已正确转义或使用`<![CDATA[...]]>`包裹

## 参考资料
- Gitee项目：https://gitee.com/CodingPeppa/meal_ordering_system
- GitHub项目：https://github.com/Good-Night-Unicorn/SSM_Restaurant-ordering-system
