# 餐厅智能点餐管理系统

## 项目简介
这是一个基于SSM框架（Spring + Spring MVC + MyBatis）的餐厅点餐管理系统，使用SQL Server数据库，具有智能推荐、营养分析、数据可视化等创新功能。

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
│   │   ├── AdminController.java
│   │   └── IndexController.java
│   ├── service/            # 服务接口
│   │   ├── impl/          # 服务实现类
│   │   ├── UserService.java
│   │   ├── TableService.java
│   │   ├── CategoryService.java
│   │   ├── DishService.java
│   │   └── OrderService.java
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
│   │       └── admin/
│   └── static/          # 静态资源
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
在SQL Server Management Studio中，打开并执以下文件：
```
src/main/resources/sql/init_db.sql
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
src/main/resources/sql/test_data.sql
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
3. 配置Tomcat路径：`D:\JAVA\Tomcat9\apache-tomcat-9.0.115`
4. 在 `Deployment` 标签页，点击 `+` -> `Artifact`
5. 选择 `restaurant-ordering-system:war exploded`
6. 设置 `Application context` 为 `/`

### 3. 下载SQL Server JDBC驱动
在 `pom.xml` 中已配置，Maven会自动下载。

如果下载失败，可以手动下载并安装：
```bash
mvn install:install-file -Dfile=sqljdbc4.jar -DgroupId=com.microsoft.sqlserver -DartifactId=sqljdbc4 -Dversion=4.0 -Dpackaging=jar
```

或者在 `pom.xml` 中修改依赖范围为 `system` 并指定本地路径。

### 4. 运行项目
1. 点击运行按钮启动Tomcat
2. 在浏览器中访问：`http://localhost:8080/`

## 功能说明

### 前台功能
1. **用户注册/登录**
   - 访问：`/user/login` 或 `/user/register`
2. **浏览菜品**
   - 访问：`/dish/list`
   - 支持分类筛选和关键词搜索
3. **营养分析（创新功能）**
   - 访问：`/dish/nutrition`
   - 根据热量范围筛选菜品
4. **桌位状态可视化（创新功能）**
   - 访问：`/table/visual`
   - 可视化展示桌位状态
5. **点餐**
   - 先选择桌位：`/table/list`
   - 然后点餐：`/order/create?tableId=1`
6. **订单管理**
   - 我的订单：`/order/my`
   - 订单详情：`/order/detail?id=1`

### 后台功能（需要管理员账号）
1. **后台首页**
   - 访问：`/admin/index`
   - 需要管理员权限（role=0）
2. **菜品管理**
   - 菜品列表：`/dish/admin/list`
   - 添加菜品：`/dish/admin/add`
   - 编辑菜品：`/dish/admin/edit?id=1`
3. **餐桌管理**
   - 餐桌列表：`/table/admin/list`
   - 添加餐桌：`/table/admin/add`
   - 编辑餐桌：`/table/admin/edit?id=1`
4. **订单管理**
   - 订单列表：`/order/admin/list`
   - 更新订单状态
5. **数据统计（创新功能）**
   - 访问：`/admin/statistics`
   - 使用ECharts展示订单趋势、菜品排行等

## 测试账号
执行 `test_data.sql` 后会创建以下测试账号：
- **管理员**：admin / admin123
- **普通用户**：user1 / user123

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
   - 积分等级制度
   - 积分记录表

## 下一步需要做的事情
1. **完善Service和Controller**
   - 补充PointsService和RecommendLogService
   - 实现智能推荐算法
2. **测试所有功能**
   - 确保注册、登录、点餐、支付等流程正常运行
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

## 作者信息
- **姓名**：文孜豪
- **学号**：423128040114
- **学校**：河北地质大学
- **专业**：计算机科学与技术
- **课程**：企业级框架开发

## 参考资料
- Gitee项目：https://gitee.com/CodingPeppa/meal_ordering_system
- GitHub项目：https://github.com/Good-Night-Unicorn/SSM_Restaurant-ordering-system
