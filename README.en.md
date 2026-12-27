# KuaiYin DouDiZhu · 快银斗地主

**DouDiZhu source code · Hundred Cattle (Bullfight) source code · Birds and Animals (FQZS) source code · Complete Android card game project**

[简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [English](README.en.md)

[Source Repository](https://github.com/alibabamayun888/kuaiyin-doudizhu) · [Download / Releases](https://github.com/alibabamayun888/kuaiyin-doudizhu/releases)

Source code purchase / commercial license / customization:


---

## 1. Project Overview

KuaiYin DouDiZhu is a complete Android card-game project containing:

- **DouDiZhu**: 0.1 / 1 / 5 / 10 rooms, room selection, landlord bidding, card play, settlement, robots.
- **Hundred Cattle (Bullfight)**: 4x / 10x rooms, room selection, betting, deal, reveal, settlement.
- **Birds and Animals (FQZS)**: room selection, betting, draw, settlement.
- **Native Android client**: Cocos2d-x 3.12 + Lua.
- **Erlang game server**: gateway, center node, game server.
- **MySQL database**: players, orders, game records, logs, announcements, robot config, admin data.
- **Node.js admin panel**: users, login history, recharge orders, withdrawal workflow, DAU, retention, profit, online players, round query, robot config.
- **Deployment documents**: client, server, database, admin panel.

> This README is available in Simplified Chinese, Traditional Chinese, and English.
> The in-game UI is currently Simplified Chinese; documentation is available in three languages.

## 2. Product Screenshots

### 1. Main Lobby

![KuaiYin DouDiZhu main lobby](docs/assets/Screenshots/1111.png)

### 2. DouDiZhu Room Selection

![DouDiZhu room selection](docs/assets/Screenshots/2222.png)

### 3. DouDiZhu Table

![DouDiZhu source code game table](docs/assets/Screenshots/3333.png)

### 4. DouDiZhu Game

![DouDiZhu source code game](docs/assets/Screenshots/333333.png)

### 5. Hundred Cattle Room Selection

![Hundred Cattle room selection](docs/assets/Screenshots/44444.png)

### 6. Hundred Cattle Table

![Hundred Cattle source code table](docs/assets/Screenshots/5555.png)

### 7. Hundred Cattle Settlement

![Hundred Cattle source code settlement](docs/assets/Screenshots/4444.png)

### 8. Birds and Animals (FQZS)

![Birds and Animals source code game](docs/assets/Screenshots/666666.png)

### 9. Operations Admin Panel

![Admin overview](docs/assets/Screenshots/8888.png)

![Admin data management](docs/assets/Screenshots/9999.png)



## 3. Features
## 3. Features

### DouDiZhu

- 0.1 / 1 / 5 / 10 rooms
- Room selection and matching
- Landlord bidding / doubling
- Card play, hints, auto-play, countdown
- Settlement, coin changes, game records
- Dynamic robot configuration
- Mid-game forfeit and seat release

### Hundred Cattle

- 4x / 10x rooms
- Room selection, banker, betting
- Table, robots, deal, reveal
- Banker and player settlement
- Coin flow and game records

### Birds and Animals

- Room selection and betting
- Draw and settlement
- Robots and online records
- Coin flow

### Login and Accounts

- Guest login
- Phone number + password login
- 11-digit phone validation
- Login dialog closes after successful login
- Test account: `13123456789 / 123456`

### Admin Panel

- Admin login and password change
- Users, IP, device information
- Login history
- Recharge order query
- Simulated recharge orders
- Withdrawal workflow: apply, approve, reject, pay, voucher
- Daily active users
- 1 / 3 / 15 / 30-day retention
- Platform profit and profit by game
- Online players by game
- Game round query
- Dynamic robot configuration
- Admin audit log

> All recharge, withdrawal, and robot features are for demonstration, development, and learning environments.

## 4. Tech Stack

| Module | Technology |
|---|---|
| Client | Cocos2d-x 3.12, Lua, C++, Android SDK 23, NDK r10e, JDK 8 |
| Server | Erlang/OTP 18.3, gen_server, ETS, TCP, MySQL |
| Database | MySQL 5.6+ |
| Admin backend | Node.js 16+, native HTTP, mysql2, scrypt |
| Admin frontend | HTML, CSS, vanilla JavaScript, Fetch API |
| Deployment | Linux, Apache 2.4, FRP, systemd / nohup |
| Client build | Cocos2d-x 3.12, Python 2.7, Android SDK, ADB |

## 5. Source Package Contents

```text
client/       Android native client source (Cocos2d-x Lua)
server/       Erlang game server source
database/     Main and log database SQL
houtai/       Admin panel source (Node.js + frontend)
docs/         Screenshots, source notes, deployment docs, SEO files
```

### Included

- Client Lua logic
- DouDiZhu gameplay
- Hundred Cattle gameplay
- Birds and Animals gameplay
- Erlang gateway, center node, game server
- MySQL schema and logs
- Admin pages for users, recharge, withdrawals, retention, profit, rounds, robots
- Server and admin deployment docs
- Admin and test account documentation

### Not Included

- Real-money payment or withdrawal integration
- Third-party payment SDK
- Illegal gambling, fraud, or agent recruitment features
- Unlicensed third-party art, music, or fonts

## 6. Documentation

- [Client source notes](docs/CLIENT_SOURCE.md)
- [Server source notes](docs/SERVER_SOURCE.md)
- [Admin source notes](docs/ADMIN_SOURCE.md)
- [Server deployment guide](docs/SERVER_DEPLOY.md)
- [Admin deployment guide](docs/ADMIN_DEPLOY.md)
- [SEO / Search indexing checklist](SEO_CHECKLIST.md)

## 7. Download and Demo

- Demo APK: see [Releases](https://github.com/alibabamayun888/kuaiyin-doudizhu/releases)
- Source package: contact below


## 8. Commercial License and Customization

Available services:

- Full source package
- Single-project commercial license
- Custom development
- Server/client deployment
- Admin panel customization
- Robot configuration
- Technical support

Contact:

- Email: **ttpoker40@gmail.com**
- Telegram: **@alibabama401**

## 9. Disclaimer

This project is for learning, technical research, demonstrations, and compliant development only.

- No real-money recharge, withdrawal, or gambling services are provided.
- Do not use it for illegal gambling, fraud, money laundering, violations involving minors, or any other illegal purpose.
- Users must verify local laws, game rights, trademarks, art, and audio licenses.
- Obtain proper commercial authorization before commercial use.
- No guarantee is made regarding approval by any platform or any earnings.

**Do not use this project for gambling or illegal activities.**
