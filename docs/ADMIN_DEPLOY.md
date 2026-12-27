# 快银斗地主后台部署文案

## 一、后台地址和账号（先看这里）

- 后台地址：`http://47.243.45.57:39201/ky-admin/`
- 管理员账号：`admin`
- 管理员密码：`KyAdmin@2026`
- 修改密码入口：后台右上角“修改密码”

测试游戏账号：

- 手机号：`13123456789`
- 密码：`123456`
- 角色 ID：`11000106`

---

## 二、后台架构

```text
浏览器
  │
  ▼
公网 47.243.45.57:39201
  │  FRP → 虚拟机 Apache 80
  ▼
Apache 2.4
  │  /ky-admin/ 反向代理
  ▼
Node.js 后台服务 127.0.0.1:39202
  │
  ▼
MySQL
  ├── kuaiyin_server1
  └── kuaiyin_server1_log
```

### 组件

- Node.js 16.20.2 后台服务
- MySQL 5.6+
- Apache 2.4 反向代理
- SELinux
- FRP（公网端口映射）
- 纯 HTML + JavaScript + CSS 前端
- 后台服务文件：`server.js`
- 前端文件：`public/index.html`

## 三、硬件和软件要求

### 最低配置

- CPU：2 核
- 内存：4GB
- 磁盘：20GB
- 操作系统：CentOS 7 / Rocky Linux 7 64 位

### 推荐配置

- CPU：4 核
- 内存：8GB
- 磁盘：50GB
- 与 MySQL 同机时建议内存 8GB 以上

### 软件依赖

- Node.js 16.20.2
- MySQL 客户端和 MySQL 服务
- Apache 2.4
- `mysql2` Node 模块
- 浏览器：Chrome / Edge / Firefox

当前机器已经存在 `mysql2`：

```text
/root/server/qm2cliadmin-admin/node_modules
```

部署时可以直接复用。

## 四、源码路径

交付目录：

`D:\ChatGgt_work\work_kuaiyindoudizhu\houtai`

目录内容：

```text
houtai/
├── server.js
└── public/
    └── index.html
```

线上目录：

`/root/ddz/ky_admin`

目录内容：

```text
/root/ddz/ky_admin/
├── server.js
├── public/index.html
├── admin.log
└── node_modules -> /root/server/qm2cliadmin-admin/node_modules
```

## 五、数据库准备

后台服务启动时会自动创建以下表（如果不存在）：

- `ky_admin_users`：管理员账号
- `ky_admin_audit`：管理员操作审计
- `ky_robot_configs`：机器人动态配置
- `ky_withdraw_orders`：提现申请、审核、打款记录

主库：

`kuaiyin_server1`

日志库：

`kuaiyin_server1_log`

数据库连接默认：

```text
host: 127.0.0.1
port: 3306
user: root
password: 123456
main db: kuaiyin_server1
log db: kuaiyin_server1_log
```

生产环境请通过环境变量修改：

```bash
export KY_ADMIN_PORT=39202
export KY_ADMIN_HOST=0.0.0.0
export KY_DB_HOST=127.0.0.1
export KY_DB_USER=root
export KY_DB_PASS=你的数据库密码
export KY_DB_MAIN=kuaiyin_server1
export KY_DB_LOG=kuaiyin_server1_log
```

## 六、后台编译和部署

后台是纯 Node.js，不需要打包编译；前端是单个 HTML，不需要 npm build。

### 1. 上传源码

把 Windows 目录：

```text
D:\ChatGgt_work\work_kuaiyindoudizhu\houtai
```

上传到：

```text
/root/ddz/ky_admin
```

或者使用 Git/SCP 从仓库复制。

### 2. 处理 Node 模块

方式 A：复用已有 `mysql2`

```bash
cd /root/ddz/ky_admin
ln -s /root/server/qm2cliadmin-admin/node_modules node_modules
```

方式 B：重新安装

```bash
cd /root/ddz/ky_admin
npm install mysql2
```

### 3. 启动后台服务

```bash
cd /root/ddz/ky_admin
NODE_PATH=/root/server/qm2cliadmin-admin/node_modules \
  nohup node server.js > admin.log 2>&1 < /dev/null &
```

检查：

```bash
tail -20 /root/ddz/ky_admin/admin.log
ps -ef | grep 'node server.js' | grep -v grep
```

日志出现：

```text
[ky-admin] listening on 0.0.0.0:39202
```

表示启动成功。

### 4. 检查后台接口

```bash
curl -s http://127.0.0.1:39202/api/me
```

未登录返回：

```json
{"error":"unauthorized"}
```

说明服务正常。

### 5. 浏览器访问

```text
http://47.243.45.57:39201/ky-admin/
```

## 七、Apache 反向代理配置

后台 Node 监听内部端口 `39202`，公网通过 Apache 提供：

`http://47.243.45.57:39201/ky-admin/`

配置 `/etc/httpd/conf.d/ky_admin.conf`：

```apache
ProxyPass /ky-admin/ http://127.0.0.1:39202/
ProxyPassReverse /ky-admin/ http://127.0.0.1:39202/
```

启用并重启 Apache：

```bash
/usr/sbin/httpd -t
systemctl reload httpd
```

### SELinux

如果 Apache 不能连接 Node，需执行：

```bash
setsebool -P httpd_can_network_connect 1
```

检查：

```bash
getsebool httpd_can_network_connect
```

输出应为：

```text
httpd_can_network_connect --> on
```

### 公网映射

当前测试环境通过 FRP 把公网 `47.243.45.57:39201` 映射到虚拟机 80 端口上的 Apache，再由 Apache 反向代理到 Node 39202。

对应 FRP 配置在：

`D:\ChatGgt_work\_tools\frp\frp_0.61.2_windows_amd64\frpc-ddz.toml`

```toml
[[proxies]]
name = "ddz-admin"
type = "tcp"
localIP = "192.168.56.131"
localPort = 80
remotePort = 39201
```

该 FRP 进程需要启动；公网 39201 实际映射到虚拟机 Apache 80，而不是直接映射 Node 39202。

## 八、后台首次登录

1. 打开：

```text
http://47.243.45.57:39201/ky-admin/
```

2. 输入：

- 用户名：`admin`
- 密码：`KyAdmin@2026`

3. 点击“登录”进入后台。

4. 右上角“修改密码”可以修改管理员密码。

5. 修改密码后，后续登录使用新密码。

## 九、后台功能说明

### 运营概览

显示：

- 注册用户数
- 当前在线人数
- 周期活跃用户
- 周期充值
- 累计充值
- 累计提现
- 累计抽水
- 周期登录次数
- 最近 30 天活跃趋势

### 用户信息

查询：

- 用户 ID
- 昵称
- 账号
- IP
- 设备
- DID
- 金币
- 累计充值/提现/抽水
- 最后登录时间

### 用户登录记录

数据来自 `log_login`，支持用户 ID、IP、时间范围、分页。

### 充值订单

数据来自 `player_pay`，支持：

- 用户 ID
- 订单号
- 昵称
- 支付方式
- 时间范围
- 分页

模拟器充值会写入：

- `pay_way = SIM`
- `order_id = SIM...`
- `pay_status = 1`
- `state = 1`

历史说明：本次改造之前的模拟充值没有订单记录，不会自动补历史。

### 提现管理

数据表：`ky_withdraw_orders`

流程：

1. 创建提现申请（状态 0 待审核）；
2. 批准 → 状态 1；
3. 打款 → 状态 2，可填写打款凭证；
4. 驳回 → 状态 3；
5. 打款成功后自动增加 `player.total_cash_rmb`。

页面支持按用户 ID、状态查询和分页。

### 每日活跃

显示日期、活跃用户、新增用户、登录次数。

### 留存分析

按首次登录日分组，显示第 1/3/15/30 天留存人数和百分比。

### 平台 / 游戏利润

- 平台利润 = 周期内充值 - 用户累计提现；
- 分游戏利润 = 金币流水净额取反，作为经营参考。

### 各游戏在线

只统计当前实际存在的游戏：

- 斗地主
- 飞禽走兽
- 百人牛牛

数据来自：

- `log_all_poke_online`
- `log_all_fowlsbeasts_online`
- `log_all_hundred_online`

### 牌局查询

数据来源：

- 斗地主 `log_poke_result`
- 飞禽走兽 `log_fowlsbeasts`

支持游戏、用户 ID、房间 ID、时间范围、分页。

### 机器人配置

支持：

- 机器人开关
- 每房间数量
- 金币范围
- 胜率
- 下注范围
- 充值参数
- 抽水参数
- 启用房间/倍场

保存后写入：

`/root/ddz/kuaiyin/runtime/robot_config.txt`

游戏服热读取，无需重启。

## 十、机器人配置文件

文件：

`/root/ddz/kuaiyin/runtime/robot_config.txt`

格式：

```text
game|room|enabled|robot_count|coin_min|coin_max|win_rate|bet_min|bet_max|recharge|pump
```

当前已有配置：

- `ddz` 房间 101-104
- `brnn` 房间 0（全房间）
- `fqzs` 房间 0（全房间）

`room_id=0` 表示该游戏所有房间；具体房间 ID 可以单独覆盖。

## 十一、后台常见问题

### 1. 页面空白/JS 报错

检查：

- 强制刷新浏览器 `Ctrl + F5`；
- 确认线上 `/root/ddz/ky_admin/public/index.html` 是最新版；
- 查看 `admin.log`；
- 检查 `/ky-admin/api/me` 是否 401。

### 2. 登录返回 401

检查：

- 账号密码是否最新；
- 管理员表 `ky_admin_users`；
- Cookie 是否被浏览器禁用；
- 访问地址是否为 `/ky-admin/` 而不是根路径。

### 3. 后台 502/503

检查：

- Node 服务是否运行；
- Apache 是否能访问 127.0.0.1:39202；
- SELinux `httpd_can_network_connect`；
- Apache 配置是否正确。

### 4. 充值订单为空

检查：

- 是否使用最新客户端；
- 是否使用本次改造后的模拟器充值；
- `player_pay` 是否有记录；
- 页面日期范围是否包含充值时间。

### 5. 牌局查询为空

检查：

- `log_poke_result`、`log_fowlsbeasts` 是否有数据；
- 日期范围；
- 游戏筛选；
- 用户 ID/房间 ID 是否准确。

## 十二、备份、升级和回滚

### 备份

```bash
cp -a /root/ddz/ky_admin /root/ky_admin_backup_$(date +%Y%m%d%H%M)
mysqldump -uroot -p123456 --single-transaction kuaiyin_server1 > /root/ky_admin_db_backup.sql
```

### 升级

1. 备份 `houtai` 和数据库；
2. 上传新 `server.js` 和 `public/index.html`；
3. 重启 Node 进程；
4. 强制刷新后台页面；
5. 验证登录、机器人、提现、充值、牌局页面。

### 回滚

1. 停止 Node；
2. 恢复备份目录；
3. 恢复数据库备份（仅当升级涉及表结构变化时）；
4. 启动 Node；
5. 验证公网地址。

## 十三、安全说明

- 后台当前公网可访问；
- 默认密码已经设置为 `KyAdmin@2026`，上线后应立即修改；
- 建议后续增加 HTTPS；
- 建议限制管理后台访问 IP；
- 不要将 MySQL 3306 暴露到公网；
- 不要把 root 数据库密码提交到公开仓库；
- 定期备份数据库和源码。

## 提现来源说明
- 客户端提现申请会镜像进入后台 ky_withdraw_orders（source=client）。
- 后台页面可直接查看并批准、驳回、打款。
- 后台手工创建的提现申请 source=admin。
- 打款时 client 来源不会重复累计 total_cash_rmb，admin 来源会累计。

