# 快银斗地主 · KuaiYin DouDiZhu

**斗地主源码 · 百人牛牛源码 · 飞禽走兽源码 · 棋牌游戏三合一完整项目**

[简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [English](README.en.md)

[源码仓库](https://github.com/alibabamayun888/kuaiyin-doudizhu) · [下载 / Releases](https://github.com/alibabamayun888/kuaiyin-doudizhu/releases)


---

## 一、项目简介

快银斗地主是一套完整的安卓棋牌游戏项目，包含：

- **斗地主**：0.1 / 1 / 5 / 10 场，支持选房、叫地主、出牌、结算、机器人
- **百人牛牛**：4 倍场、10 倍场，支持选房、下注、发牌、开牌、结算
- **飞禽走兽**：选房、下注、开奖、结算
- **原生安卓客户端**：Cocos2d-x 3.12 + Lua
- **Erlang 游戏服务端**：网关、中心节点、游戏服
- **MySQL 数据库**：玩家、充值、牌局、日志、公告、机器人、后台数据
- **Node.js 运营后台**：用户、登录记录、充值订单、提现管理、留存、利润、在线人数、牌局查询、机器人配置
- **部署文档**：服务器、数据库、后台、客户端说明

> 本说明提供简体中文、繁体中文、English 三个版本。
> 游戏界面当前为简体中文；文档提供三语版本。

## 二、产品截图

### 1. 主大厅

![快银斗地主主大厅 斗地主源码 百人牛牛源码](docs/assets/Screenshots/1111.png)

### 2. 斗地主选房

![斗地主源码 选房](docs/assets/Screenshots/2222.png)

### 3. 斗地主牌桌

![斗地主源码 牌桌](docs/assets/Screenshots/3333.png)

### 4. 斗地主牌局

![斗地主源码 牌局](docs/assets/Screenshots/333333.png)

### 5. 百人牛牛选房

![百人牛牛源码 选房](docs/assets/Screenshots/44444.png)

### 6. 百人牛牛牌桌

![百人牛牛源码 牌桌](docs/assets/Screenshots/5555.png)

### 7. 百人牛牛结算

![百人牛牛源码 结算](docs/assets/Screenshots/4444.png)

### 8. 飞禽走兽

![飞禽走兽源码 游戏](docs/assets/Screenshots/666666.png)

### 9. 运营后台

![运营后台](docs/assets/Screenshots/8888.png)

![运营后台 数据管理](docs/assets/Screenshots/9999.png)




## 三、功能列表
## 三、功能列表

### 斗地主

- 0.1 场、1 场、5 场、10 场
- 选房、进房、匹配
- 叫地主 / 抢地主 / 加倍
- 出牌、提示、托管、倒计时
- 牌局结算、输赢金币、牌局记录
- 机器人动态配置
- 牌局中退出认输和座位释放

### 百人牛牛

- 4 倍场 / 10 倍场
- 选房、上庄、下注
- 牌桌、机器人、发牌、开牌
- 庄家结算、闲家结算
- 金币流水与牌局记录

### 飞禽走兽

- 选房、下注、押注
- 开奖、结算
- 机器人和在线记录
- 金币流水

### 登录与用户

- 游客登录
- 手机号 + 密码登录
- 手机号 11 位校验
- 登录成功自动关闭登录弹窗


### 运营后台

- 管理员登录、修改密码
- 用户信息、IP、设备
- 用户登录记录
- 充值订单查询
- 模拟器充值订单
- 提现管理：申请、批准、驳回、打款、凭证
- 每日活跃
- 1 / 3 / 15 / 30 日留存
- 平台利润、分游戏利润
- 各游戏在线人数
- 牌局查询
- 机器人动态配置
- 管理员操作审计

> 后台中的所有充值、提现、机器人配置均用于演示、开发和学习环境。

## 四、技术栈

| 模块 | 技术 |
|---|---|
| 客户端 | Cocos2d-x 3.12、Lua、C++、Android SDK 23、NDK r10e、JDK 8 |
| 服务端 | Erlang/OTP 18.3、gen_server、ETS、TCP、MySQL |
| 数据库 | MySQL 5.6+ |
| 后台服务 | Node.js 16+、原生 HTTP、mysql2、scrypt |
| 后台前端 | HTML、CSS、原生 JavaScript、Fetch API |
| 部署 | Linux、Apache 2.4、FRP、systemd / nohup |
| 客户端构建 | Cocos2d-x 3.12、Python 2.7、Android Studio/SDK、ADB |

## 五、源码包内容

```text
client/       安卓客户端源码（Cocos2d-x Lua）
server/       Erlang 游戏服务端源码
database/     主库和日志库 SQL
houtai/       运营后台源码（Node.js + 前端）
docs/         截图、源码说明、部署文档、SEO 文件
```

### 包含的主要模块

- 客户端 Lua 逻辑
- 斗地主玩法
- 百人牛牛玩法
- 飞禽走兽玩法
- Erlang 网关、中心节点、游戏服
- MySQL 表结构和日志
- 后台用户、充值、提现、留存、利润、牌局、机器人页面
- 服务器和后台部署文档
- 管理员和测试账号说明

### 不包含

- 真实货币充值/提现接口
- 第三方支付 SDK
- 非法赌博、诈骗、代理招募功能
- 第三方版权未授权的美术、音乐和字体

## 六、文档

- [客户端源码说明](docs/CLIENT_SOURCE.md)
- [服务器源码说明](docs/SERVER_SOURCE.md)
- [后台源码说明](docs/ADMIN_SOURCE.md)
- [服务器部署文档](docs/SERVER_DEPLOY.md)
- [后台部署文档](docs/ADMIN_DEPLOY.md)
- [SEO / 搜索收录清单](SEO_CHECKLIST.md)

## 七、下载和演示

- 演示 APK：请查看 [Releases](https://github.com/alibabamayun888/kuaiyin-doudizhu/releases)
- 源码包下载 ：请通过下方联系方式咨询


## 八、商业授权和二次开发

可咨询：

- 完整源码包；
- 单项目商业授权；
- 二次开发；
- 服务端/客户端部署；
- 后台功能定制；
- 机器人配置；
- 技术支持。

请联系：

- Email：**ttpoker40@gmail.com**
- Telegram：**@alibabama401**

## 九、免责声明

本项目仅供学习、技术研究、演示及合规项目开发使用。

- 不提供真实货币充值、提现或赌博服务；
- 不得用于非法赌博、诈骗、洗钱、未成年人保护违规或其他违法用途；
- 使用者应自行确认所在地区法律法规、游戏版权、商标、美术和音频资源授权；
- 商业使用前请取得相应授权；
- 本项目不保证任何平台审核通过，不承诺任何收益。

**请勿将本项目用于赌博或违法行为。**
