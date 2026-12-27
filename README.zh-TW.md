# 快銀鬥地主 · KuaiYin DouDiZhu

**鬥地主原始碼 · 百人牛牛原始碼 · 飛禽走獸原始碼 · 棋牌遊戲三合一完整專案**

[简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [English](README.en.md)

[原始碼倉庫](https://github.com/alibabamayun888/kuaiyin-doudizhu) · [下載 / Releases](https://github.com/alibabamayun888/kuaiyin-doudizhu/releases)


---

## 一、專案簡介

快銀鬥地主是一套完整的安卓棋牌遊戲專案，包含：

- **鬥地主**：0.1 / 1 / 5 / 10 場，支援選房、叫地主、出牌、結算、機器人
- **百人牛牛**：4 倍場、10 倍場，支援選房、下注、發牌、開牌、結算
- **飛禽走獸**：選房、下注、開獎、結算
- **原生安卓客戶端**：Cocos2d-x 3.12 + Lua
- **Erlang 遊戲伺服器**：閘道、中心節點、遊戲服
- **MySQL 資料庫**：玩家、儲值、牌局、日誌、公告、機器人、後台資料
- **Node.js 營運後台**：使用者、登入紀錄、儲值訂單、提現管理、留存、利潤、線上人數、牌局查詢、機器人設定
- **部署文件**：伺服器、資料庫、後台、客戶端說明

> 本說明提供簡體中文、繁體中文、English 三個版本。
> 遊戲介面目前為簡體中文；文件提供三語版本。

## 二、產品截圖

### 1. 主大廳

![快銀鬥地主主大廳 鬥地主原始碼 百人牛牛原始碼](docs/assets/Screenshots/1111.png)

### 2. 鬥地主選房

![鬥地主原始碼 選房](docs/assets/Screenshots/2222.png)

### 3. 鬥地主牌桌

![鬥地主原始碼 牌桌](docs/assets/Screenshots/3333.png)

### 4. 鬥地主牌局

![鬥地主原始碼 牌局](docs/assets/Screenshots/333333.png)

### 5. 百人牛牛選房

![百人牛牛原始碼 選房](docs/assets/Screenshots/44444.png)

### 6. 百人牛牛牌桌

![百人牛牛原始碼 牌桌](docs/assets/Screenshots/5555.png)

### 7. 百人牛牛結算

![百人牛牛原始碼 結算](docs/assets/Screenshots/4444.png)

### 8. 飛禽走獸

![飛禽走獸原始碼 遊戲](docs/assets/Screenshots/666666.png)

### 9. 營運後台

![營運後台](docs/assets/Screenshots/8888.png)

![營運後台 資料管理](docs/assets/Screenshots/9999.png)




## 三、功能列表
## 三、功能列表

### 鬥地主

- 0.1 場、1 場、5 場、10 場
- 選房、進房、配對
- 叫地主 / 搶地主 / 加倍
- 出牌、提示、託管、倒數計時
- 牌局結算、輸贏金幣、牌局紀錄
- 機器人動態設定
- 牌局中退出認輸與座位釋放

### 百人牛牛

- 4 倍場 / 10 倍場
- 選房、上莊、下注
- 牌桌、機器人、發牌、開牌
- 莊家結算、閒家結算
- 金幣流水與牌局紀錄

### 飛禽走獸

- 選房、下注、押注
- 開獎、結算
- 機器人與線上紀錄
- 金幣流水

### 登入與使用者

- 遊客登入
- 手機號 + 密碼登入
- 手機號 11 位校驗
- 登入成功自動關閉登入彈窗
- 測試帳號：`13123456789 / 123456`

### 營運後台

- 管理員登入、修改密碼
- 使用者資訊、IP、裝置
- 使用者登入紀錄
- 儲值訂單查詢
- 模擬器儲值訂單
- 提現管理：申請、批准、駁回、打款、憑證
- 每日活躍
- 1 / 3 / 15 / 30 日留存
- 平台利潤、分遊戲利潤
- 各遊戲線上人數
- 牌局查詢
- 機器人動態設定
- 管理員操作稽核

> 後台中的所有儲值、提現、機器人設定皆用於演示、開發與學習環境。

## 四、技術棧

| 模組 | 技術 |
|---|---|
| 客戶端 | Cocos2d-x 3.12、Lua、C++、Android SDK 23、NDK r10e、JDK 8 |
| 伺服器 | Erlang/OTP 18.3、gen_server、ETS、TCP、MySQL |
| 資料庫 | MySQL 5.6+ |
| 後台服務 | Node.js 16+、原生 HTTP、mysql2、scrypt |
| 後台前端 | HTML、CSS、原生 JavaScript、Fetch API |
| 部署 | Linux、Apache 2.4、FRP、systemd / nohup |
| 客戶端建置 | Cocos2d-x 3.12、Python 2.7、Android Studio/SDK、ADB |

## 五、原始碼包內容

```text
client/       安卓客戶端原始碼（Cocos2d-x Lua）
server/       Erlang 遊戲伺服器原始碼
database/     主庫和日誌庫 SQL
houtai/       營運後台原始碼（Node.js + 前端）
docs/         截圖、原始碼說明、部署文件、SEO 文件
```

### 包含的主要模組

- 客戶端 Lua 邏輯
- 鬥地主玩法
- 百人牛牛玩法
- 飛禽走獸玩法
- Erlang 閘道、中心節點、遊戲服
- MySQL 表結構和日誌
- 後台使用者、儲值、提現、留存、利潤、牌局、機器人頁面
- 伺服器與後台部署文件
- 管理員與測試帳號說明

### 不包含

- 真實貨幣儲值/提現介面
- 第三方支付 SDK
- 非法賭博、詐騙、代理招募功能
- 第三方版權未授權的美術、音樂與字型

## 六、文件

- [客戶端原始碼說明](docs/CLIENT_SOURCE.md)
- [伺服器原始碼說明](docs/SERVER_SOURCE.md)
- [後台原始碼說明](docs/ADMIN_SOURCE.md)
- [伺服器部署文件](docs/SERVER_DEPLOY.md)
- [後台部署文件](docs/ADMIN_DEPLOY.md)
- [SEO / 搜尋收錄清單](SEO_CHECKLIST.md)

## 七、下載與演示

- 演示 APK：請查看 [Releases](https://github.com/alibabamayun888/kuaiyin-doudizhu/releases)
- 原始碼包下載：請透過下方聯絡方式諮詢


## 八、商業授權與二次開發

可諮詢：

- 完整原始碼包；
- 單專案商業授權；
- 二次開發；
- 伺服器/客戶端部署；
- 後台功能客製化；
- 機器人設定；
- 技術支援。

請聯絡：

- Email：**ttpoker40@gmail.com**
- Telegram：**@alibabama401**

## 九、免責聲明

本專案僅供學習、技術研究、演示及合規專案開發使用。

- 不提供真實貨幣儲值、提現或賭博服務；
- 不得用於非法賭博、詐騙、洗錢、未成年人保護違規或其他違法用途；
- 使用者應自行確認所在地區法律法規、遊戲版權、商標、美術與音訊資源授權；
- 商業使用前請取得相應授權；
- 本專案不保證任何平台審核通過，不承諾任何收益。

**請勿將本專案用於賭博或違法行為。**
