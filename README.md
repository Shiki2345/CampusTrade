# 校园二手交易平台 - 项目文档

## 1. 项目概述

本项目是一个为校园用户设计的闲置物品交易平台。它涵盖了从用户注册、登录，到发布商品、浏览购买，再到订单管理和状态流转的完整业务闭环。

---

## 2. 技术栈

*   **后端**: Java Spring Boot 2.7.5, Spring Data JPA, MySQL 8.0, Maven
*   **前端**: Vue 3, Vue Router, Vite, Tailwind CSS
*   **数据库**: MySQL 5.7/8.0
*   **认证**: JWT (JSON Web Token)

---

## 3. 运行指南

### 后端 (Spring Boot)

1.  **数据库配置**: 
    *   在 MySQL 中创建一个名为 `campus_trade` 的数据库。
    *   执行项目根目录下的 `mySQL脚本.sql` 以创建表和插入模拟数据。
    *   打开 `src/main/resources/application.properties`，修改 `spring.datasource.password` 为您自己的数据库密码。
2.  **启动服务**:
    *   在项目根目录下 `d:\勉強\大三上\数据库\实验\实验三\` 打开终端。
    *   执行 `mvn spring-boot:run` 命令。
    *   后端服务将在 `http://localhost:8080` 启动。

### 前端 (Vue 3)

1.  **安装依赖**:
    *   在项目根目录下 `d:\勉強\大三上\数据库\实验\实验三\` 打开终端。
    *   执行 `npm install` 命令。
2.  **启动服务**:
    *   执行 `npm run dev` 命令。
    *   前端开发服务器将在 `http://localhost:5173` (或另一个可用端口) 启动。
3.  **访问应用**: 在浏览器中打开 Vite 提供的地址即可访问。

**注意**: 必须先启动后端服务，前端才能正常获取数据。

---

## 4. 项目文件结构说明

### 后端 (`campus-trade/`)

```
.
├── pom.xml                   # Maven 依赖与项目配置文件
└── src
    └── main
        ├── java/com/example/campustrade/
        │   ├── CampusTradeApplication.java # Spring Boot 主启动类
        │   ├── common/
        │   │   ├── GlobalExceptionHandler.java # 全局异常处理器，统一捕获并返回错误信息
        │   │   └── R.java                      # 统一 API 响应结果封装类
        │   ├── controller/
        │   │   ├── OrderController.java    # 处理订单创建、查询、状态更新的 API
        │   │   ├── ProductController.java  # 处理商品发布、列表、详情查询的 API
        │   │   └── UserController.java     # 处理用户注册和登录的 API
        │   ├── dto/                          # Data Transfer Objects, 用于接口数据传输
        │   │   ├── CreateOrderDTO.java
        │   │   ├── UpdateOrderStatusDTO.java
        │   │   ├── UserLoginDTO.java
        │   │   └── UserRegisterDTO.java
        │   ├── entity/                       # JPA 实体类，直接映射数据库表
        │   │   ├── Order.java
        │   │   ├── Product.java
        │   │   └── User.java
        │   ├── repository/                   # 数据访问层 (DAO), Spring Data JPA 接口
        │   │   ├── OrderRepository.java
        │   │   ├── ProductRepository.java
        │   │   └── UserRepository.java
        │   ├── service/                      # 业务逻辑层
        │   │   ├── OrderService.java
        │   │   ├── ProductService.java
        │   │   └── UserService.java
        │   └── util/
        │       └── TokenUtil.java            # JWT Token 生成与解析工具类
        └── resources/
            └── application.properties        # Spring Boot 核心配置文件 (数据库, 服务器端口, JWT密钥)
```

### 前端 (`frontend/`)

```
.
├── index.html                  # 应用主 HTML 入口文件
├── package.json                # Node.js 依赖与项目脚本配置文件 (npm)
├── tailwind.config.js          # Tailwind CSS 配置文件
└── src/
    ├── App.vue                 # Vue 应用的根组件，承载所有页面视图
    ├── main.js                 # Vue 应用的入口文件，初始化 Vue 实例和路由
    ├── api/
    │   └── index.js            # 封装所有与后端交互的 Axios API 请求
    ├── assets/
    │   └── main.css            # 全局 CSS, 引入 Tailwind CSS
    ├── components/
    │   ├── OrderCard.vue       # 可复用的订单卡片组件
    │   └── ProductCard.vue     # 可复用的商品卡片组件
    ├── router/
    │   └── index.js            # Vue Router 配置文件，定义所有页面路由
    └── views/
        ├── HomeView.vue        # 首页 (商品广场)
        ├── ProductDetailView.vue # 商品详情页
        └── UserCenterView.vue  # 个人中心 (订单列表)
```

---

## 5. API 接口文档总结

**Base URL**: `http://localhost:8080/api`

### 用户模块 (`/users`)

| 方法   | 路径                | 认证 | 描述         | 请求体示例                                        |
| :----- | :------------------ | :--- | :----------- | :------------------------------------------------ |
| `POST` | `/register`         | 否   | 用户注册     | `{"studentId": "...", "username": "...", ...}`    |
| `POST` | `/login`            | 否   | 用户登录     | `{"studentId": "...", "password": "..."}`         |

### 商品模块 (`/products`)

| 方法   | 路径                | 认证 | 描述                       | 查询参数/路径参数                       |
| :----- | :------------------ | :--- | :------------------------- | :-------------------------------------- |
| `POST` | `/`                 | 是   | 发布新商品                 | 请求体: `Product` 对象                  |
| `GET`  | `/`                 | 否   | 获取商品列表               | 可选查询参数: `categoryId` (number)     |
| `GET`  | `/{id}`             | 否   | 获取单个商品详情           | 路径参数: `id` (number)                 |

### 订单模块 (`/orders`)

| 方法    | 路径                  | 认证 | 描述                       | 请求体/路径参数                               |
| :------ | :-------------------- | :--- | :------------------------- | :-------------------------------------------- |
| `POST`  | `/`                   | 是   | (买家) 创建订单            | 请求体: `{"productId": ...}`                  |
| `GET`   | `/my`                 | 是   | 获取当前用户的所有订单     | 无                                            |
| `PATCH` | `/{orderId}/status`   | 是   | (卖家/买家) 更新订单状态   | 路径参数: `orderId`<br>请求体: `{"status": "已发货"}` |
