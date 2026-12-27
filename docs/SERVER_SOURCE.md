# 快银斗地主服务器源码说明文案

## 测试账号

- 游戏手机号：`13123456789`
- 游戏密码：`123456`
- 角色 ID：`11000106`
- 后台地址：`http://47.243.45.57:39201/ky-admin/`
- 后台账号：`admin`
- 后台密码：`KyAdmin@2026`

## 一、服务器概述

服务器是 Erlang/OTP 游戏服务端，负责：

- 账号登录、游客登录、手机号密码登录；
- 斗地主、百人牛牛、飞禽走兽游戏逻辑；
- 网关转发、游戏服房间和牌桌；
- 充值订单和金币发放；
- 玩家数据、牌局日志、登录日志、在线统计；
- 公告下发；
- 机器人配置运行时读取；
- 后台运营数据查询所依赖的数据库写入。

服务端源码目录：

`D:\ChatGgt_work\work_kuaiyindoudizhu\server\kuaiyin_trunk\src`

当前运行目录：

`/root/ddz/kuaiyin`

当前节点：

- `kuaiyin_center@192.168.56.131`
- `kuaiyin_gateway@192.168.56.131`
- `game_server1@192.168.56.131`

当前端口：

- 网关：`7799`
- 游戏服：`20001`
- 公网 FRP 网关：`47.243.45.57:17799`
- 公网 FRP 游戏服：`47.243.45.57:20001`

## 二、开发语言和使用技术

### 开发语言

- Erlang/OTP 18.3
- SQL（MySQL）
- Shell
- 协议数据格式：Erlang term / binary / msgpack / JSON 兼容字段

### 使用技术

- Erlang/OTP gen_server
- ETS 内存表
- MySQL
- TCP 长连接
- 自定义二进制协议
- FRP 内网穿透
- 多节点分布式 Erlang
- 机器人运行时配置热读取

### 数据库

- 主库：`kuaiyin_server1`
- 日志库：`kuaiyin_server1_log`

## 三、服务端目录结构

```text
server/kuaiyin_trunk/
├── src/                        Erlang 源码
│   ├── pp/                     协议处理
│   ├── mod/                    gen_server 模块
│   ├── lib/                    游戏逻辑库
│   ├── dbagent/                数据库访问层
│   ├── data/                   静态配置表
│   ├── proto/                  协议编解码
│   ├── by/                     捕鱼相关
│   └── ...
├── include/                    头文件和 record 定义
├── config/                     server/gateway/center 配置
├── ebin/                       编译后的 .beam
├── Emakefile                   编译配置
└── script/                     启动和运维脚本
```

## 四、核心源码说明

### 1. `src/main.erl`

服务端入口。

主要职责：

- 启动 Erlang 应用；
- 启动网关/中心/游戏节点；
- 加载数据库连接；
- 注册进程；
- 启动 ETS 和定时任务。

启动节点时使用：

- 节点名
- cookie
- 配置文件 `config/server.config`
- ebin 搜索路径 `-pa ../ebin`

### 2. `src/pp/pp_player.erl`

处理玩家协议，当前最新修改包括：

- `11019` 模拟器充值：
  - 接收 `SIM:<金额>`；
  - 增加玩家金币；
  - 调用 `db_agent_player:insert_order` 写入 `player_pay`；
  - `pay_way` 标记为 `SIM`；
  - 累计 `player.total_recharge_rmb`；
  - 返回 11019 充值响应。

### 3. `src/pp/pp_mail.erl` 和 `src/mod/mod_misc.erl`

公告模块。

- 客户端发送 `19001` 请求公告；
- 服务端从 `sys_announce` 中读取 `type=4` 的公告；
- 第一行是标题，第二行开始是正文；
- 当前公告内容已写入数据库；
- 游戏服启动时由 `mod_misc` 加载公告板。

### 4. `src/lib/lib_poke_room.erl`

斗地主房间和玩家进出。

主要功能：

- 玩家进入/离开斗地主房间；
- 创建机器人；
- 匹配等待；
- 牌桌流程；
- 强制退出。

本次强退修改：

- 玩家在牌局中发送 16010 后：
  - 调用 `gm_endpoke`，按当前牌局认输结算；
  - 调用 `logout_room`；
  - 立即删除 `ETS_ROOM_PLAYER` 座位；
  - `Ret = 0`；
  - 清空玩家 `table_attr`；
- 返回大厅后可立即重新进入其他房间。

同时接入机器人运行时金币范围：

```erlang
{Min, Max} = robot_runtime:coin_range("ddz", RoomId, {trunc(Min0), trunc(Max0)})
```

### 5. `src/lib/lib_table.erl` 和 `src/mod/mod_table.erl`

牌桌结算和牌局结束。

- `gm_endpoke` 可结束当前牌局；
- 计算当前牌局结果；
- 通知房间 `finish`；
- 释放牌桌资源。

### 6. `src/lib/robot_runtime.erl`

本次新增机器人运行时配置模块。

配置文件：

`/root/ddz/kuaiyin/runtime/robot_config.txt`

格式：

```text
game|room|enabled|robot_count|coin_min|coin_max|win_rate|bet_min|bet_max|recharge|pump
```

功能：

- `enabled/3`：读取游戏/房间机器人开关；
- `robot_count/3`：读取机器人数量；
- `coin_range/3`：读取机器人金币范围；
- `bet_range/3`：读取下注范围；
- `win_rate/3`：读取胜率；
- `recharge/3`：读取充值参数；
- `pump/3`：读取抽水参数。

后台保存机器人配置时会写入该文件，游戏服下一次读取即生效，不需要重启。

### 7. `src/mod/mod_hundred_douniu_room.erl`

百人牛牛房间。

已接入：

- 机器人开关；
- 每个房间的机器人数；
- 机器人金币范围。

### 8. `src/lib/fowlsbeasts_util.erl`

飞禽走兽工具库。

已接入：

- 机器人金币范围；
- 机器人玩家生成。

### 9. `src/dbagent/db_agent_player.erl`

玩家数据库访问。

主要表：

- `player`
- `account_auth`
- `player_pay`
- `ban_account_list`
- `ban_ip_list`
- 邀请码、充值、账号信息等。

模拟充值订单写入：

`db_agent_player:insert_order/14`

### 10. `src/dbagent/db_agent_log.erl`

日志数据库访问。

对应日志库：

`kuaiyin_server1_log`

重要日志：

- `log_login`：登录记录
- `log_poke_result`：斗地主结果
- `log_fowlsbeasts`：飞禽走兽记录
- `log_coin`：金币流水
- `log_pay`：支付流水
- `log_all_poke_online`：斗地主在线
- `log_all_hundred_online`：牛牛在线
- `log_all_fowlsbeasts_online`：飞禽走兽在线

## 五、数据库表说明

### 主库 `kuaiyin_server1`

- `player`：玩家资料、金币、累计充值/提现/抽水
- `account_auth`：账号密码
- `player_pay`：充值订单
- `player_recharge`：充值产品记录
- `player_receive_info`：提现/收款资料
- `sys_announce`：公告
- `ky_admin_users`：后台管理员
- `ky_admin_audit`：后台操作审计
- `ky_robot_configs`：机器人配置
- `ky_withdraw_orders`：提现订单

### 日志库 `kuaiyin_server1_log`

- `log_login`：登录
- `log_poke_result`：斗地主牌局
- `log_fowlsbeasts`：飞禽走兽牌局
- `log_coin`：金币流水
- `log_pay`：支付流水
- `log_all_poke_online`
- `log_all_hundred_online`
- `log_all_fowlsbeasts_online`

## 六、主要业务流程

### 登录

1. 客户端连接网关；
2. 网关转发登录请求；
3. 服务端校验账号或创建游客；
4. 返回角色 ID、金币、登录 token；
5. 客户端进入主大厅。

### 模拟器充值

1. 客户端发送 `11019`，数据为 `SIM:<金额>`；
2. 服务端增加玩家金币；
3. 服务端写入 `player_pay`；
4. 服务端累计 `total_recharge_rmb`；
5. 后台充值订单页面可查询。

### 斗地主

1. 玩家进入房间；
2. 服务端创建或加入牌桌；
3. 必要位置生成机器人；
4. 发牌、叫地主、出牌；
5. 结算写入 `log_poke_result`；
6. 玩家点击退出；
7. 牌局中退出会认输并释放座位。

### 公告

1. 服务端启动时读取 `sys_announce` 中 `type=4` 的记录；
2. 客户端点击“公告”发送 `19001`；
3. 服务端返回公告内容；
4. 客户端将第一行显示为标题，第二行开始显示为正文。

### 机器人配置

1. 后台修改 `ky_robot_configs`；
2. 后台写入 `/root/ddz/kuaiyin/runtime/robot_config.txt`；
3. 游戏服通过 `robot_runtime` 读取；
4. 不重启游戏服即可生效。

## 七、源码注意事项

- 当前线上部分模块是逐文件编译到 `ebin`，正式发布建议完整编译整个 `src`。
- 修改 Erlang 源码后必须重新编译对应 `.erl`，并重启节点。
- 修改静态配置表 `src/data/*.erl` 后同样需要重新编译。
- 数据库结构以 `database/kuaiyin_server1_latest.sql` 和 `database/kuaiyin_server1_log_latest.sql` 为准。
- 后端新增的 `ky_*` 表和后台 admin 表在主库 `kuaiyin_server1` 中。

## 客户端提现镜像
- lib_player:bank_cash 处理 28008 后，除写入 bank_cash 外，还调用 db_agent_bank:insert_withdraw_order 写入 ky_withdraw_orders（source=client）。
- 后台可按提现管理流程审核和打款。

