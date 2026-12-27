# GitHub SEO / Search Indexing Checklist

Repository:

`https://github.com/alibabamayun888/kuaiyin-doudizhu`

## 1. Repository name

```text
kuaiyin-doudizhu
```

## 2. Repository About / Description

推荐直接填写：

```text
快银斗地主源码｜斗地主·百人牛牛·飞禽走兽三合一，Cocos2d-x Lua 安卓客户端 + Erlang 游戏服务端 + MySQL + Node.js 运营后台；含完整源码、数据库、部署文档和产品截图，适合学习、研究、商业授权与二次开发。
```

## 3. Repository Topics

按顺序填写：

```text
doudizhu
ddz
dou-dizhu
niuniu
hundred-cattle
fqzs
birds-and-animals
poker-game
card-game
android-game
lua
cocos2dx
erlang
mysql
game-server
multiplayer-game
game-source
admin-panel
source-code
chinese-game
```

## 4. Website

填写 GitHub Pages 地址：

```text
https://alibabamayun888.github.io/kuaiyin-doudizhu/
```

如果自定义域名，请把 `robots.txt`、`sitemap.xml` 里的域名一起替换。

## 5. GitHub Pages 开启方法

1. 打开仓库 Settings；
2. 左侧选择 Pages；
3. Source 选择 `Deploy from a branch`；
4. Branch 选择 `main`，目录选择 `/docs`；
5. 点击 Save；
6. 等待 Pages 构建完成；
7. 打开 `https://alibabamayun888.github.io/kuaiyin-doudizhu/` 确认页面正常。

## 6. 上传顺序

把 `github_release` 目录里的文件复制到仓库根目录：

```text
README.md
README.zh-CN.md
README.zh-TW.md
README.en.md
SEO_CHECKLIST.md
LICENSE.md
docs/
  index.html
  robots.txt
  sitemap.xml
  manifest.json
  screenshots/
  CLIENT_SOURCE.md
  SERVER_SOURCE.md
  ADMIN_SOURCE.md
  SERVER_DEPLOY.md
  ADMIN_DEPLOY.md
```

## 7. Demo APK

当前 APK 约 115MB，超过 GitHub 单文件 100MB 限制，**不要直接 commit APK**。

请：

1. 打开仓库 Releases；
2. 新建 Release，例如 `v1.2.1`；
3. 把 APK 上传为 Release asset；
4. 在 README 的 Releases 链接中指向该 Release。

## 8. Google 收录

1. 打开 Google Search Console；
2. 添加 `https://alibabamayun888.github.io/kuaiyin-doudizhu/`；
3. 验证网站所有权；
4. 提交 `sitemap.xml`；
5. 使用 URL Inspection 请求收录首页；
6. 等待 Google 抓取；
7. 用以下搜索验证：

```text
site:alibabamayun888.github.io/kuaiyin-doudizhu
```

```text
site:github.com/alibabamayun888/kuaiyin-doudizhu
```

## 9. Microsoft Edge / Bing 收录

Microsoft Edge 使用 Bing 搜索，推荐提交到：

```text
https://www.bing.com/webmasters
```

操作：

1. 打开 Bing Webmaster Tools；
2. 添加站点 `https://alibabamayun888.github.io/kuaiyin-doudizhu/`；
3. 验证所有权；
4. 提交 sitemap；
5. 请求 URL 索引；
6. 用 `site:alibabamayun888.github.io/kuaiyin-doudizhu` 验证。

## 10. GitHub 站内搜索

确保以下字段都填写：

- Repository name
- About description
- Topics
- README 第一段关键词
- Releases 说明
- 图片 alt 文本

本仓库已包含：

```text
斗地主源码
百人牛牛源码
飞禽走兽源码
棋牌游戏源码
Cocos2d-x
Lua
Erlang
MySQL
游戏服务端
运营后台
```

## 11. 提升浏览和下载的建议

- Release 中上传 APK，并写清版本、截图、更新内容；
- README 顶部保留产品截图和下载链接；
- 每张图片使用含关键词的 alt 文本；
- 文章/README 使用 H2、H3 结构和清晰段落；
- 在 X、Facebook、YouTube 发布技术内容时链接回 GitHub 仓库；
- 外部文章使用 GitHub 仓库链接和 Pages 链接；
- 不要刷关键词或重复堆砌；
- 每月更新一次 README 或 Release；
- 可以加 GitHub Discussions 或 Issues 作为技术咨询入口。

## 12. GitHub Social Preview

建议上传：

```text
docs/social-preview.png
```

路径：

```text
Repository Settings → Social preview
```

## 13. 安全清理

公开前务必删除：

- 数据库真实密码；
- root 密码；
- FRP token；
- 管理员真实密码；
- 真实用户手机号、IP、设备号；
- 真实服务器地址；
- 真实支付/提现配置。

## 14. 合规声明

仓库和演示视频中加入：

> 本项目仅用于学习、技术研究和合规开发，不提供真实货币充值、提现或赌博服务。禁止用于非法赌博、诈骗或其他违法用途。

## 15. 推荐关键词

### 中文

```text
斗地主源码
百人牛牛源码
飞禽走兽源码
棋牌游戏源码
棋牌源码下载
棋牌游戏开发
棋牌服务端
棋牌后台
```

### 繁体

```text
鬥地主原始碼
百人牛牛原始碼
飛禽走獸原始碼
棋牌遊戲原始碼
```

### English

```text
DouDiZhu source code
Doudizhu game source
Hundred Cattle source code
Bullfight source code
FQZS source code
Android card game source code
Cocos2d-x Lua source code
Erlang game server
```
