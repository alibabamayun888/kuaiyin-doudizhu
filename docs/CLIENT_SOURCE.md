# 快银斗地主客户端源码说明文案

## 测试账号

- 手机号：`13123456789`
- 密码：`123456`
- 角色 ID：`11000106`
- 昵称：`快银测试玩家`
- 初始金币：`1000`
- 游客登录：直接点击“游客”

## 一、项目概述

- 项目名称：快银斗地主
- 客户端版本：`1.2.1`
- Android 包名：`com.rainman.kuaiyin`
- 客户端类型：Cocos2d-x 3.12 原生 Android Lua 客户端
- 游戏模式：
  - 斗地主
  - 百人牛牛
  - 飞禽走兽
- 登录方式：
  - 游客登录
  - 手机号 + 密码登录
- 不包含：
  - 第三方 SDK 登录
  - 启动更新弹窗
  - 第三方支付 SDK

客户端源码目录：

`D:\ChatGgt_work\work_kuaiyindoudizhu\client\GameRoom\code\kuaiyin`

客户端 APK：

`D:\ChatGgt_work\work_kuaiyindoudizhu\client\kuaiyin_native_public.apk`

## 二、开发语言与使用技术

### 开发语言

- Lua 5.1 / LuaJIT：主要游戏逻辑和 UI 逻辑
- C++：Cocos2d-x 3.12 引擎底层
- Java：Android 启动 Activity 和原生壳
- GLSL：Cocos2d-x 引擎内置渲染
- JSON / CSB / PNG / JPG / MP3：配置、UI、美术和音频资源

### 技术栈

- Cocos2d-x 3.12
- Cocos Studio CSB
- Lua MVC 框架
- Android SDK 23
- Android NDK r10e
- JDK 8
- Python 2.7（Cocos 编译脚本依赖）
- ADB
- 原生 Android 打包，不使用第三方登录 SDK、不使用第三方支付 SDK

## 三、客户端目录说明

```text
client/GameRoom/code/kuaiyin/
├── src/                        Lua 游戏逻辑
│   ├── game_config.lua         服务器地址、端口、全局配置
│   ├── GameClass.lua           场景切换、UI层、资源缓存、网络初始化
│   ├── data/                   登录、充值、公告、设置、邮件等数据通信
│   ├── ui/                     登录、大厅、设置、公告、背包、邮件等界面
│   ├── games/                  斗地主、百人牛牛、飞禽走兽
│   ├── lib/                    网络、连接处理、工具
│   └── protocolnew/            协议定义
├── res/                        图片、CSB、音频、字体、动画资源
├── frameworks/runtime-src/     Android 原生工程
└── config.json                 Cocos 工程配置
```

## 四、主要源码说明

### 1. `src/game_config.lua`

用途：

- 配置平台地址、游戏网关地址、端口；
- 配置 CDN、公告、充值等外部地址；
- 配置当前公网环境和本地环境。

当前公网连接：

- 公网 IP：`47.243.45.57`
- 网关端口：`17799`
- 游戏服端口：`20001`

### 2. `src/GameClass.lua`

主要职责：

- 启动和场景切换；
- `openGameWithIdx` 切换登录、平台大厅、斗地主、牛牛、飞禽走兽等场景；
- 添加 UI 层；
- 清理缓存和纹理；
- 网络连接初始化；
- 全局提示框；
- 键盘事件和全局事件。

与本次修复相关的逻辑：

- 从飞禽走兽退出后重新进入平台大厅；
- 主大厅点击百人牛牛时按按钮身份选择游戏，不再依赖触摸坐标猜测；
- 游戏入口统一通过 `GAMESIDX_TO_SCENCE_ID` 映射。

### 3. 登录模块

文件：

- `src/ui/loginui/LoginFront.lua`
- `src/ui/setting/SettingUI.lua`
- `src/data/LoginCom.lua`
- `src/data/LoginDB.lua`

`LoginFront`：

- 首次进入登录页只显示“游客”和“登录”；
- 不再提前显示错误的“玩家正在登录”；
- 点击“登录”打开手机号和密码输入面板；
- 点击“游客”走游客登录流程。

`SettingUI` 手机号密码登录：

- 支持手机号和密码输入；
- 登录成功后销毁 SettingUI 面板；
- 已取消“账号与当前账号相同”的提前拦截；
- 登录成功后通过 `Game:initNetWork()` 继续连接游戏服。

测试账号：

- 手机号：`13123456789`
- 密码：`123456`

### 4. 主大厅

文件：

- `src/ui/mainhall/HallUI.lua`
- `src/ui/hud/HallNiuniu.lua`
- `src/ui/hud/HudAllUI.lua`

主大厅负责：

- 展示斗地主、百人牛牛、飞禽走兽三个入口；
- 点击百人牛牛进入 `HallNiuniu` 选房；
- 点击斗地主进入斗地主选房；
- 点击飞禽走兽进入飞禽走兽场景；
- 公告、设置、充值、邮件、客服等入口。

入口修复：

- `checkSubGame(btn_game, i-1, false)`，不再通过触摸 x 坐标映射;
- 避免在部分分辨率或滚动状态下，点击牛牛被误判为飞禽走兽；
- 主大厅只保留实际存在的三个游戏入口。

### 5. 斗地主模块

目录：

`src/games/ddz/`

主要文件：

- `views/DDZPlayUI.lua`：牌局界面、背景、计时、出牌、操作按钮
- `views/DDZJieSuanUI.lua`：结算界面
- `models/DDZPlayCom.lua`：牌局流程、退出、续局
- `models/DDZPlayDB.lua`：牌局数据、房间类型、底注
- `models/DDZNetCom.lua`：斗地主协议

本次修复内容：

- 结算层 zOrder 提升到 9999；
- 打开新结算界面前销毁旧结算层；
- 结算按钮同时绑定父节点和子节点；
- 结算“退出/续局”事件增加日志；
- 斗地主背景增加兜底 Sprite，避免 CSB 背景节点不可见时出现黑屏；
- 使用无水印青绿色兜底背景 `DouDiZhu_FightBg01_Near.png`；
- 强退由服务端 `lib_poke_room:player_leave` 处理，客户端返回大厅后可立即重新进入房间。

### 6. 飞禽走兽模块

目录：

`src/games/fqzs/`

主要文件：

- `views/AnimalsUI.lua`：飞禽走兽下注和开奖界面
- `views/MainScene.lua`：飞禽走兽入口场景
- `models/AnimCom.lua`：进入/离开飞禽走兽协议
- `models/AnimDB.lua`：飞禽走兽数据

退出流程：

- `AnimalsUI:onBackClicked()` 弹出确认；
- 确认后销毁 AnimalsUI；
- `AnimCom:onExit()` 发送 21001 退出请求；
- 打开平台大厅。

### 7. 百人牛牛模块

目录：

`src/games/brnn/`

主要文件：

- `views/BullUI.lua`：10 倍场、4 倍场牌桌和结算
- `models/BullCom.lua`：牛牛协议
- `models/BullDB.lua`：房间、下注、玩家数据

10 倍场背景：

- 原 `panel_bg10` 资源不完整时，回退显示 `panel_bg4`；
- 已验证 10 倍场下注、发牌、开奖、结算。

### 8. 公共 UI

关键文件：

- `src/ui/common/UIer.lua`：界面基类
- `src/ui/common/ModalDialog.lua`：通用确认弹框
- `src/ui/common/GameEntryUI.lua`：游戏加载入口
- `src/ui/notice/NoticeUI.lua`：公告板
- `src/ui/hud/Notice.lua`：系统公告弹框

公告说明：

- 公告由服务端 `sys_announce` 提供；
- 第一行作为标题；
- 第二行开始作为正文；
- 当前公告标题为“公告”，正文为：
  “游戏中定于2026年10月10日在马尼拉大厦派送活动，与会者赠送50元；”

### 9. 充值模块

文件：

- `src/data/RechargeCom.lua`
- `src/ui/recharge/RechargeUI.lua`

当前行为：

- 不使用第三方支付 SDK；
- 点击微信/支付宝会走模拟器充值；
- 客户端向服务器发送 `SIM:<金额>`；
- 服务端 11019 处理并增加金币；
- 服务端自动写入模拟充值订单。

## 五、客户端构建

### 构建环境

- Windows 10/11 64 位
- 8GB 以上内存，建议 16GB
- Cocos2d-x 3.12
- Python 2.7
- Android SDK 23
- Android NDK r10e
- JDK 8
- ADB

### 构建命令

```powershell
$env:ANDROID_SDK_ROOT='D:\tool\pyenv\android-sdk-windows'
$env:ANDROID_HOME='D:\tool\pyenv\android-sdk-windows'
$env:NDK_ROOT='D:\tool\pyenv\android-ndk-r10e'
$env:ANT_ROOT='D:\tool\pyenv\ant\bin'
$env:JAVA_HOME='D:\Client\Unity\Editor\Data\PlaybackEngines\AndroidPlayer\OpenJDK'
$env:Path="D:\Python27;$env:JAVA_HOME\bin;$env:Path"

# 必须先清理 assets/src，确保最新 Lua 被复制进 APK
Remove-Item -Recurse -Force 'D:\ChatGgt_work\ky\frameworks\runtime-src\proj.android\assets\src'

& 'D:\Python27\python.exe' `
  'D:\tool\pyenv\cocos2d-x-3.12\tools\cocos2d-console\bin\cocos.py' `
  compile -p android -s 'D:\ChatGgt_work\ky' -m debug -j 4 --ap android-23
```

生成 APK：

`D:\ChatGgt_work\ky\frameworks\runtime-src\proj.android\bin\GameRoom-debug.apk`

### 安装和登录

```powershell
adb -s 127.0.0.1:16384 install -r GameRoom-debug.apk
adb -s 127.0.0.1:16384 shell am force-stop com.rainman.kuaiyin
adb -s 127.0.0.1:16384 shell am start -n com.rainman.kuaiyin/org.cocos2dx.lua.AppActivity
```

## 六、客户端验收项

- 首次进入登录页：不显示“玩家正在登录”；
- 点击“游客”：进入游客大厅；
- 点击“登录”：出现手机号、密码输入框；
- 使用 `13123456789 / 123456` 登录：进入大厅，登录框自动关闭；
- 主大厅只显示：斗地主、百人牛牛、飞禽走兽；
- 飞禽走兽退出后点击百人牛牛：进入牛牛选房；
- 斗地主 0.1/1/5/10 场可完成整局并结算；
- 牛牛 4 倍/10 倍场可下注、结算；
- 公告弹框可显示正文；
- 模拟器充值成功后后台能查询到充值订单。
