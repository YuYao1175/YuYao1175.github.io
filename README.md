# 个人网站

> 线上地址：**https://yuyao1175.github.io/**（仓库 `YuYao1175/YuYao1175.github.io`，GitHub Pages 自动发布）

一个不依赖任何框架和外部资源的静态个人网站：深/浅色主题、响应式布局、滚动显现动画、移动端菜单，纯手写 HTML + CSS + JS。

## 文件结构

```
personal-site/
├── index.html        # 页面结构与全部文案
├── styles.css        # 样式与主题配色
├── main.js           # 交互逻辑
├── assets/
│   └── favicon.svg   # 站点图标
└── README.md
```

## 本地预览

```bash
cd personal-site
python3 -m http.server 8000
# 浏览器打开 http://localhost:8000
```

也可以直接双击 `index.html` 打开（不需要构建）。

## 改成你自己的内容

| 要改的东西 | 位置 |
| --- | --- |
| 浏览器标题、描述 | `index.html` 顶部 `<title>` 与 `<meta name="description">` |
| 名字 / 一句话介绍 | `index.html` 中 `.hero` 区块 |
| 关于我、技能标签 | `index.html` 的 `#about` 区块 |
| 项目卡片 | `index.html` 的 `#projects` 区块 |
| 笔记列表 | `index.html` 的 `#notes` 区块 |
| 邮箱与社交链接 | `index.html` 的 `#contact` 区块（把 `mailto:` 和 `#` 换成真实地址） |
| 主色调 | `styles.css` 开头的 `--accent`、`--accent-2` |

## 先用临时公网链接（无需账号）

```bash
cd personal-site
bash start-public.sh
```

脚本会启动本地服务并通过 localhost.run 建立反向隧道，输出一个 `https://xxxx.app.lhr.life` 链接。该链接：

- 只在本机服务和隧道进程存活期间有效，进程退出或手机重启后失效；
- 域名可能轮换，重新运行脚本即可得到新链接；
- 免费线路带宽有限，首次打开可能慢几秒。

需要长期稳定的地址时，用下面的正式部署：

## 部署

任选一种，都是免费的：

### 1. GitHub Pages

```bash
cd personal-site
git init
git add .
git commit -m "init personal site"
git branch -M main
git remote add origin https://github.com/<你的用户名>/<仓库名>.git
git push -u origin main
```

在 GitHub 仓库的 **Settings → Pages** 里，Source 选 `Deploy from a branch`，分支选 `main`、目录选 `/ (root)`，保存后等待一两分钟即可访问 `https://<你的用户名>.github.io/<仓库名>/`。

如果仓库名就叫 `<你的用户名>.github.io`，访问地址就是 `https://<你的用户名>.github.io/`。

### 2. Vercel

注册并导入 GitHub 仓库，Framework Preset 选 `Other`，Root Directory 选 `personal-site`（如果仓库根目录就是站点文件则不用改），直接 Deploy。

### 3. Netlify

把 `personal-site` 整个文件夹拖到 Netlify 的 Deploy 页面即可。

### 4. Cloudflare Pages

上传目录或连接 Git 仓库，构建命令留空，输出目录填 `.`。

## 绑定自定义域名

在部署平台的域名设置里添加你的域名，然后按提示到域名服务商处添加一条 CNAME 记录（GitHub Pages / Vercel / Netlify / Cloudflare Pages 都会给出具体目标地址）。设置好后开启 HTTPS 即可。

## 加新页面

复制 `index.html` 为如 `about.html`，保留 `<head>` 里的主题脚本和 `styles.css`、`main.js` 引用，改掉正文即可。导航链接指向对应的 `.html` 文件。
