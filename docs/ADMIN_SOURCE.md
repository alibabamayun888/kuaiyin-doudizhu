# 快银斗地主运营后台源码说明文案

## 后台地址与账号

- 地址：`http://47.243.45.57:39201/ky-admin/`
- 管理员：`admin`
- 密码：`KyAdmin@2026`
- 后台入口按钮：右上角“修改密码”
- 测试游戏账号：
  - 手机号：`13123456789`
  - 密码：`123456`
  - 角色 ID：`11000106`

## 一、项目概述

快银斗地主运营后台是独立部署的 Node.js 管理后台，用于查看和操作运营数据。

主要功能：

- 管理员登录；
- 管理员修改密码；
- 用户信息、IP、设备；
- 用户登录记录；
- 充值订单；
- 提现管理：
  - 创建提现申请
  - 待审核
  - 批准
  - 驳回
  - 打款
  - 打款凭证
  - 累计提现更新
- 每日活跃；
- 1/3/15/30 日留存；
- 平台利润和分游戏利润；
- 各游戏在线人数（仅斗地主、飞禽走兽、百人牛牛）；
- 牌局查询；
- 机器人动态配置。

后台源码目录：

`D:\ChatGgt_work\work_kuaiyindoudizhu\houtai`

线上部署目录：

`/root/ddz/ky_admin`

## 二、开发语言与使用技术

### 后端

- Node.js 16.20.2
- JavaScript（CommonJS）
- 原生 `http` 模块
- `mysql2/promise`
- 文件系统写入运行配置
- `crypto` 模块进行管理员密码 scrypt 加密和随机 token 生成

### 前端

- 单页 HTML
- 原生 JavaScript
- 原生 CSS
- Fetch API
- Cookie 会话
- 无 Vue/React 等前端构建依赖

### 数据库和部署

- MySQL 5.6+
- Apache 2.4 反向代理
- SELinux
- FRP 免端口穿透
- Linux 64 位系统

## 三、源码结构

```text
houtai/
├── server.js            Node.js 后台服务端
└── public/
    └── index.html       后台管理页面
```

线上目录：

```text
/root/ddz/ky_admin/
├── server.js
├── public/index.html
├── admin.log
└── node_modules -> /root/server/qm2cliadmin-admin/node_modules
```

## 四、`server.js` 主要说明

### 1. 启动和数据库

启动端口：

- 默认 `39202`
- 可通过 `KY_ADMIN_PORT` 环境变量修改

数据库配置：

- `KY_DB_HOST`，默认 `127.0.0.1`
- `KY_DB_USER`，默认 `root`
- `KY_DB_PASS`，默认 `123456`
- `KY_DB_MAIN`，默认 `kuaiyin_server1`
- `KY_DB_LOG`，默认 `kuaiyin_server1_log`

### 2. 管理员登录

- 表：`ky_admin_users`
- 账号密码不保存明文；
- 使用 `scrypt` 加密；
- 登录成功后生成随机 token；
- 以 Cookie `ky_admin_token` 保存；
- 会话有效期 24 小时；
- 登录失败返回 401；
- 默认管理员：`admin / KyAdmin@2026`。

### 3. 管理员修改密码

页面右上角“修改密码”：

- 输入原密码；
- 输入新密码；
- 确认新密码；
- 调用 `/api/password`；
- 原密码错误拒绝；
- 新密码至少 8 位；
- 修改后写入 `ky_admin_audit`。

### 4. 用户信息

接口：`/api/users`

查询字段：

- 用户 ID
- 昵称
- 账号
- 最后登录 IP
- 设备
- 设备号 DID
- 金币
- 累计充值
- 累计提现
- 最后登录时间

支持按 ID、昵称、账号、IP、设备、DID 搜索和分页。

### 5. 用户登录记录

接口：`/api/logins`

数据源：

`kuaiyin_server1_log.log_login`

支持：

- 用户 ID
- IP
- 时间范围
- 分页

字段：

- 用户 ID
- 账号名
- 账号类型
- 等级
- 登录时间
- IP
- DID
- 渠道

### 6. 充值订单

接口：`/api/recharge-orders`

数据源：

`kuaiyin_server1.player_pay`

支持：

- 用户 ID
- 订单号
- 昵称
- 支付方式
- 时间范围
- 分页
- 订单金额、订单数、充值金币汇总

模拟器充值订单：

- 服务端 11019 收到 `SIM:<金额>`；
- 写入 `player_pay`；
- `pay_way = SIM`；
- 后台可查询。

历史说明：

- 本次补丁前发生但没有写订单的模拟充值，不会自动补历史订单。

### 7. 提现管理

页面：`提现管理`

接口：

- `GET /api/withdrawals`
- `POST /api/withdrawals/create`
- `POST /api/withdrawals/action`

数据表：

`ky_withdraw_orders`

状态：

- `0`：待审核
- `1`：已批准
- `2`：已打款
- `3`：已驳回

页面功能：

- 按用户 ID、状态查询；
- 创建提现申请；
- 批准；
- 驳回；
- 打款；
- 填写打款凭证；
- 打款后累计 `player.total_cash_rmb` 自动增加；
- 所有操作写入 `ky_admin_audit`。

### 8. 每日活跃

接口：`/api/active`

数据源：

- `log_login`
- `player.reg_time`

输出：

- 日期
- 活跃用户数
- 登录次数
- 新增用户数

### 9. 留存分析

接口：`/api/retention`

口径：

- 首次登录日作为分组；
- 第 1/3/15/30 天当日再次登录算留存；
- 页面显示人数占比和绝对人数。

### 10. 利润

接口：`/api/profit`

字段：

- 周期内充值
- 用户累计提现
- 累计抽水
- 平台利润（周期充值 - 用户累计提现）
- 分游戏利润

分游戏利润口径：

`-SUM(log_coin.num)`，金币流水净额取反，作为经营参考。

### 11. 各游戏在线

接口：`/api/online`

当前只统计三个实际游戏：

- 斗地主：`log_all_poke_online`
- 飞禽走兽：`log_all_fowlsbeasts_online`
- 百人牛牛：`log_all_hundred_online`

已移除不存在的红黑、梭哈、炸金花、彩票。

### 12. 牌局查询

接口：`/api/rounds`

数据源：

- 斗地主：`log_poke_result`
- 飞禽走兽：`log_fowlsbeasts`

支持：

- 游戏筛选
- 用户 ID
- 房间 ID
- 时间范围
- 分页

### 13. 机器人动态配置

页面：`机器人配置`

接口：

- `GET /api/robots`
- `POST /api/robots/save`

数据表：

`ky_robot_configs`

字段：

- 游戏
- 房间 ID（0 表示该游戏全部房间）
- 启用
- 机器人数量
- 金币下限
- 金币上限
- 胜率
- 下注下限
- 下注上限
- 充值参数
- 抽水参数
- 修改人
- 修改时间

保存后会写入：

`/root/ddz/kuaiyin/runtime/robot_config.txt`

格式：

```text
game|room|enabled|robot_count|coin_min|coin_max|win_rate|bet_min|bet_max|recharge|pump
```

游戏服通过 Erlang 模块 `robot_runtime` 读取，无需重启。

已接入：

- 斗地主：金币范围
- 百人牛牛：启用、数量、金币范围
- 飞禽走兽：金币范围

胜率、下注、充值、抽水等参数已保存并下发；部分游戏规则消费点仍需后续继续接入。

## 五、前端页面结构

`public/index.html` 包含：

- 登录弹层；
- 顶部管理员信息和“修改密码”按钮；
- 左侧菜单：
  - 运营概览
  - 用户信息
  - 用户登录记录
  - 充值订单
  - 提现管理
  - 每日活跃
  - 留存分析
  - 平台 / 游戏利润
  - 各游戏在线
  - 牌局查询
  - 机器人配置
- 各页面使用统一 `api()` 函数请求 `/ky-admin/api/...`。

## 六、部署配置

### Apache 反向代理

配置文件：

`/etc/httpd/conf.d/ky_admin.conf`

```apache
ProxyPass /ky-admin/ http://127.0.0.1:39202/
ProxyPassReverse /ky-admin/ http://127.0.0.1:39202/
```

SELinux：

```bash
setsebool -P httpd_can_network_connect 1
```

### 启动

```bash
cd /root/ddz/ky_admin
NODE_PATH=/root/server/qm2cliadmin-admin/node_modules \
  nohup node server.js > admin.log 2>&1 &
```

### 访问

`http://47.243.45.57:39201/ky-admin/`

注意：当前是 HTTP，不包含 HTTPS；公网部署建议后续加 Nginx + HTTPS。

## 七、已知边界

- 提现管理为后台人工审核/打款流程；如果客户端后续直接提交提现申请，需要再增加客户端到 `ky_withdraw_orders` 的写入接口。
- 分游戏利润目前使用金币流水净额取反，属于经营参考口径。
- 机器人胜率、充值、抽注参数已保存并下发，部分游戏的规则逻辑仍需接入。
- 管理员密码修改已有页面和接口，但暂无多管理员、角色权限和二次验证。

## 提现来源补充
- 客户端提现（28008）由服务端 lib_player:bank_cash 写入 bank_cash 的同时，会镜像插入 ky_withdraw_orders，source=client。
- 后台人工创建的提现申请 source=admin。
- 后台打款时，source=client 的订单不重复累计 total_cash_rmb（客户端提现时已累计）；source=admin 的订单打款后才累计。

