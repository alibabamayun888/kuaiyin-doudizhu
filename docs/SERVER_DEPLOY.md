# 快银斗地主服务器部署文案

## 一、测试账号和后台账号（先看这里）

### 游戏测试账号

- 手机号：`13123456789`
- 密码：`123456`
- 角色 ID：`11000106`
- 昵称：`快银测试玩家`
- 初始金币：`1000`
- 旧账号：`12900129000 / 123456`
- 游客：直接在登录页点击“游客”

### 后台管理员

- 地址：`http://47.243.45.57:39201/ky-admin/`
- 账号：`admin`
- 密码：`KyAdmin@2026`

### 当前公网游戏入口

- 网关：`47.243.45.57:17799`
- 游戏服：`47.243.45.57:20001`

---

## 二、服务器角色与部署拓扑

### 当前测试环境

```text
Android 客户端
    │
    ▼
公网 FRP：47.243.45.57
  17799 → 192.168.56.131:7799  网关
  20001 → 192.168.56.131:20001 游戏服
    │
    ▼
虚拟机 build_buyu
  IP：192.168.56.131
  root 密码：000000
  MySQL root：123456
  MySQL 主库：kuaiyin_server1
  MySQL 日志库：kuaiyin_server1_log
```

### 服务节点

- `kuaiyin_center@192.168.56.131`
- `kuaiyin_gateway@192.168.56.131`
- `game_server1@192.168.56.131`

### 服务端目录

```text
/root/ddz/kuaiyin/
├── src/                 Erlang 源码
├── include/             头文件
├── config/              节点配置
├── ebin/                编译后的 .beam
├── runtime/             机器人运行时配置
├── logs/                日志
└── Emakefile
```

源码归档目录：

`D:\ChatGgt_work\work_kuaiyindoudizhu\server\kuaiyin_trunk\src`

---

## 三、硬件和软件要求

### 推荐硬件

- CPU：4 核以上
- 内存：8GB 以上，推荐 16GB
- 磁盘：100GB 以上 SSD
- 网络：公网 IP 或可做 FRP 映射的内网地址
- Android 测试机：模拟器或真机，建议 4GB 内存以上

### 操作系统

- CentOS 7 / Rocky Linux 7 64 位
- 或同等级 Linux 64 位系统

### 软件

- Erlang/OTP 18.3
- MySQL 5.6 以上
- FRP 0.61.2 客户端和服务端
- GCC / make（如果重新编译 Erlang 模块）
- 常用工具：tar、netstat/ss、curl

### 端口

- 网关：`7799`
- 游戏服：`20001`
- Erlang 分布式节点：`9300-9399`
- MySQL：`3306`
- EPMD：`4369`（如果启用分布式节点）

防火墙需要放行：

- 公网 FRP 服务端：`7000`、`17799`、`20001`
- 如直接暴露内网：`7799`、`20001`、`4369`、`9300-9399`

推荐通过 FRP 暴露，不直接暴露 MySQL。

---

## 四、数据库准备

### 1. 创建数据库

```sql
CREATE DATABASE IF NOT EXISTS kuaiyin_server1 DEFAULT CHARACTER SET utf8mb4;
CREATE DATABASE IF NOT EXISTS kuaiyin_server1_log DEFAULT CHARACTER SET utf8mb4;
```

### 2. 导入数据库

仓库已提供：

- `D:\ChatGgt_work\work_kuaiyindoudizhu\database\kuaiyin_server1_latest.sql`
- `D:\ChatGgt_work\work_kuaiyindoudizhu\database\kuaiyin_server1_log_latest.sql`

导入命令：

```bash
mysql -uroot -p123456 --default-character-set=utf8 kuaiyin_server1 < kuaiyin_server1_latest.sql
mysql -uroot -p123456 --default-character-set=utf8 kuaiyin_server1_log < kuaiyin_server1_log_latest.sql
```

### 3. 确认关键表

主库：

```bash
mysql -uroot -p123456 kuaiyin_server1 -e "SHOW TABLES;"
```

至少确认：

- `player`
- `account_auth`
- `player_pay`
- `sys_announce`
- `ky_admin_users`
- `ky_admin_audit`
- `ky_robot_configs`
- `ky_withdraw_orders`

日志库：

```bash
mysql -uroot -p123456 kuaiyin_server1_log -e "SHOW TABLES;"
```

至少确认：

- `log_login`
- `log_poke_result`
- `log_fowlsbeasts`
- `log_coin`
- `log_pay`
- `log_all_poke_online`
- `log_all_hundred_online`
- `log_all_fowlsbeasts_online`

### 4. 确认测试账号

```bash
mysql -uroot -p123456 kuaiyin_server1 -e \
  "SELECT id,nick,account_id,account_name,phone,coin FROM player WHERE id=11000106;"
```

应看到：

- 账号：`13123456789`
- 角色 ID：`11000106`
- 金币：`1000`

密码记录在 `account_auth`：

```bash
mysql -uroot -p123456 kuaiyin_server1 -e \
  "SELECT account_id,account_type,password FROM account_auth WHERE account_id='13123456789';"
```

### 5. 公告数据

```bash
mysql -uroot -p123456 --default-character-set=utf8 kuaiyin_server1 -e \
  "SELECT id,type,content FROM sys_announce;"
```

当前公告：

```text
公告
游戏中定于2026年10月10日在马尼拉大厦派送活动，与会者赠送50元；
```

第一行是标题，第二行开始是正文。

---

## 五、服务端配置

### 1. 游戏服配置

文件：

`/root/ddz/kuaiyin/config/server.config`

需要确认：

- 监听 IP：内网网卡地址或 `0.0.0.0`
- 游戏端口：`20001`
- MySQL 主库：`kuaiyin_server1`
- MySQL 日志库：`kuaiyin_server1_log`
- MySQL 用户名/密码
- 网关节点：`kuaiyin_gateway@192.168.56.131`
- 中心节点：`kuaiyin_center@192.168.56.131`
- 服务器编号：`1`

### 2. 网关配置

配置目录：

`/root/ddz/kuaiyin/config/`

确认：

- 网关监听端口：`7799`
- 中心节点和游戏节点可达
- cookie 一致

### 3. 中心节点配置

确认：

- 节点名：`kuaiyin_center@192.168.56.131`
- cookie：`kuaiyin2026`
- 与网关、游戏服可以互通

### 4. 密码配置

演示环境数据库密码为：

- MySQL：`123456`
- root 系统密码：`000000`

正式环境必须修改并改用配置文件或环境变量管理，不要使用默认密码。

---

## 六、服务端编译

### 1. 环境变量

```bash
export ERL_HOME=/opt/erlang18
export PATH=$ERL_HOME/bin:$PATH
```

确认：

```bash
/opt/erlang18/bin/erl -version
```

### 2. 编译单个模块

已测试可用的单模块编译方式：

```bash
cd /root/ddz/kuaiyin
/opt/erlang18/bin/erlc -I include -o ebin src/lib/lib_poke_room.erl
/opt/erlang18/bin/erlc -I include -o ebin src/pp/pp_player.erl
/opt/erlang18/bin/erlc -I include -o ebin src/lib/robot_runtime.erl
/opt/erlang18/bin/erlc -I include -o ebin src/mod/mod_hundred_douniu_room.erl
/opt/erlang18/bin/erlc -I include -o ebin src/lib/fowlsbeasts_util.erl
```

### 3. 全量编译

正式发布建议全量编译：

```bash
cd /root/ddz/kuaiyin
find src -name '*.erl' -print0 | \
  xargs -0 /opt/erlang18/bin/erlc -I include -o ebin
```

如果遇到包含目录问题，补充：

```bash
-I include -I src/include
```

### 4. 检查编译结果

```bash
ls -lh ebin/lib_poke_room.beam
ls -lh ebin/pp_player.beam
ls -lh ebin/robot_runtime.beam
```

编译失败时：

- 检查 Erlang 版本；
- 检查 `include` 路径；
- 检查 `-o ebin` 目录存在；
- 不要只重启而不编译。

---

## 七、服务启动

### 1. 启动中心节点

在 `/root/ddz/kuaiyin/config` 目录执行对应中心节点启动命令，节点名：

```text
kuaiyin_center@192.168.56.131
```

cookie：

```text
kuaiyin2026
```

### 2. 启动网关节点

节点名：

```text
kuaiyin_gateway@192.168.56.131
```

端口：

```text
7799
```

### 3. 启动游戏服

已测试可用的游戏服启动方式：

```bash
cd /root/ddz/kuaiyin/config
HOME=/root /opt/erlang18/bin/erl \
  +P 500000 -smp enable \
  -pa ../ebin \
  -name game_server1@192.168.56.131 \
  -setcookie kuaiyin2026 \
  -boot start_sasl -noshell -noinput -detached \
  -kernel inet_dist_listen_min 9300 inet_dist_listen_max 9399 \
  -config server -s main server_start
```

确认游戏端口：

```bash
ss -lnt | grep ':20001'
```

确认节点进程：

```bash
ps -ef | grep beam.smp | grep game_server1
```

### 4. 重启游戏服

```bash
ps -eo pid,args | awk '/beam.smp/ && /game_server1@/ {print $1}' | xargs -r kill
sleep 2
# 再执行上面的游戏服启动命令
```

---

## 八、FRP 公网映射

### FRP 客户端配置

Windows 端配置文件：

`D:\ChatGgt_work\_tools\frp\frp_0.61.2_windows_amd64\frpc-kuaiyin.toml`

示例：

```toml
serverAddr = "47.243.45.57"
serverPort = 7000
auth.method = "token"
auth.token = "6bdddd4a5422d2e9bc123319e8a932b7cc8a2dda10a23814ea298cd42d58ac85"
transport.tls.enable = true

[[proxies]]
name = "kuaiyin-gateway"
type = "tcp"
localIP = "192.168.56.131"
localPort = 7799
remotePort = 17799

[[proxies]]
name = "kuaiyin-game"
type = "tcp"
localIP = "192.168.56.131"
localPort = 20001
remotePort = 20001
```

启动：

```powershell
D:\ChatGgt_work\_tools\frp\frp_0.61.2_windows_amd64\frpc.exe `
  -c D:\ChatGgt_work\_tools\frp\frp_0.61.2_windows_amd64\frpc-kuaiyin.toml
```

验证：

```powershell
Test-NetConnection 47.243.45.57 -Port 17799
Test-NetConnection 47.243.45.57 -Port 20001
```

后台使用 Apache 的公共入口，不要与游戏端口冲突。

---

## 九、公告和机器人运行时文件

### 公告

文件/表：

`kuaiyin_server1.sys_announce`，`type=4`

更新公告后需要重启游戏服，让 `mod_misc` 重新加载公告板。

### 机器人配置

文件：

`/root/ddz/kuaiyin/runtime/robot_config.txt`

格式：

```text
game|room|enabled|robot_count|coin_min|coin_max|win_rate|bet_min|bet_max|recharge|pump
```

后台保存机器人配置时会自动写该文件；游戏服无需重启。

---

## 十、服务端验证清单

1. `ss -lnt | grep ':20001'` 有监听；
2. 公网 `17799/20001` 可连接；
3. 客户端可登录游客或手机号；
4. 使用 `13123456789 / 123456` 可以进入大厅；
5. 公告显示完整正文；
6. 斗地主 0.1/1/5/10 场能结算；
7. 飞禽走兽、百人牛牛能下注、结算；
8. 模拟器充值后后台有充值订单；
9. 强退斗地主后可以立即重新进入；
10. 后台可以查询用户、登录、充值、牌局、机器人。

## 十一、备份和回滚

### 备份数据库

```bash
mysqldump -uroot -p123456 --single-transaction kuaiyin_server1 > backup_main.sql
mysqldump -uroot -p123456 --single-transaction kuaiyin_server1_log > backup_log.sql
```

### 备份源码

```bash
tar czf /root/ky_src_backup_$(date +%Y%m%d%H%M).tgz -C /root/ddz/kuaiyin src include config ebin
```

### 回滚

1. 停止游戏服；
2. 恢复数据库备份；
3. 恢复源码和 `ebin` 备份；
4. 启动游戏服；
5. 验证端口和登录。

## 十二、常见问题

### 1. 客户端一直登录失败

检查：

- 客户端 `game_config.lua` HOST/PORT；
- 公网 17799 是否连通；
- 网关进程是否存在；
- 网关与游戏服节点 cookie 是否一致。

### 2. 游戏服启动后端口不监听

检查：

- 是否编译了最新模块；
- `ebin` 是否存在；
- 数据库是否能连接；
- 节点名冲突；
- Erlang 分布式端口是否被防火墙拦截。

### 3. 公告为空

检查：

- `sys_announce` 是否有 `type=4` 记录；
- 内容是否有第一行标题；
- 更新后是否重启游戏服。

### 4. 后台游戏在线显示 0

检查：

- `log_all_*_online` 是否有数据；
- 游戏服是否在写入在线日志；
- 对应游戏的在线日志模块是否正常。

### 5. 后台看不到模拟器充值订单

检查：

- 是否使用最新版客户端和服务端；
- 是否在本次补丁之后重新模拟充值；
- `player_pay` 是否新增记录；
- 模拟器充值方式是否为 `pay_way=SIM`。
