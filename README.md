# 纪念日 · Anniversary Tree

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE) ![no-build](https://img.shields.io/badge/build-none-brightgreen) ![deps](https://img.shields.io/badge/dependencies-0-blue)

一个单文件的 Three.js 粒子树网页：树上挂的不是装饰球，是你自己的照片。
零构建、零 npm 依赖，`index.html` 就是全部；照片只写进本机浏览器，不经过任何服务器。

> A single-file Three.js particle tree that hangs *your own photos* on its branches. No build step, no npm dependencies, photos never leave the machine.
>
> Use it as an anniversary, birthday, Christmas or proposal gift page: 9 morphing particle shapes, MediaPipe hand-gesture control, built-in music box and falling snow.

![预览](docs/preview.jpg)

## 它能做什么

- **9 种粒子形态**：纪念树 / 爱心 / 花朵 / 土星 / 烟花 / 地球 / 千里江山 / 昙花 / 年轮，形态之间渐变切换
- **摄像头手势**（MediaPipe Hands）：握拳聚拢、张开散成星河、捏合翻开下一张照片、五指开合触发光晕
- **照片上树**：整批导入本地相册，缩略图拼进图集贴在枝条上；点开大图、左右翻页、随机或顺序
- **整库打包 `.annivpack`**：一次导出全部照片，换电脑或换浏览器拖回去即恢复（本地文件，全程不上传）
- 内置音乐盒、落雪、灯光与氛围色，右侧参数面板可调，所有改动存在本机 `localStorage`
- **拿来当什么礼物**：纪念日 / 生日 / 圣诞 / 求婚 / 周年网页礼物，改几行文案就是你们自己的日子

## 快速开始

需要一台桌面浏览器（Chrome / Edge 效果最好）。

推荐跑在一个本地静态服务上。直接双击 `index.html` 也能起树（three 已随仓库，Edge 实测可打开），但 `file://` 这个来源下照片和本机设置不保证留得住，摄像头也常被浏览器拦掉——右侧「照片库」下方会直接告诉你当前环境能不能持久化。要长期用就走下面的本地服务。

### Windows

双击 `启动.bat`。它自己找运行时：有 node 用 `node server.js`，没有用 `python -m http.server 8765`，两个都没有就用 Windows 自带的 PowerShell 服务（`server.ps1`），起好后自动打开 <http://localhost:8765>。

### macOS / Linux

```bash
node server.js          # 或 npm start
# 没有 node 就用任意静态服务器：
python3 -m http.server 8765
```

然后打开 <http://localhost:8765>。

### 已经有别的站点/服务

把整个目录（含 `index.html` 和 `three.module.js`）部署上去即可，页面本身不请求任何后端接口。

## 放照片进树

右侧「照片库」→ 选择文件夹，或把图片直接拖进页面。仓库里没有照片，首次打开会自动生成 3 张氛围占位图贴上树，保证一进来就有东西看。占位图和真实照片会混在同一个相册里，想只留自己的照片，就点「清空相册」（会连真实照片一起移出，先「导出整库」备份再做）。

换到另一台电脑：旧机器点「导出整库」得到一个 `.annivpack`，新机器点「导入整库」选中它。
想彻底免手动：把这个文件命名为 `gallery.annivpack` 放在 `index.html` 同目录，本地打开时会自动静默导入一次（只在 `localhost` / `127.0.0.1` 生效，公网部署不会触发）。

## 改成你自己的

在 `index.html` 里搜 `text: {`，改这几行就够用：

```js
text: {
  title: 'Happy Anniversary',
  caption: '致 TA · 三周年快乐',      // 树上的落款 + 大图页脚
  startDate: '2022-01-01',            // 「在一起多少天」的起点
  gate: '20250101',                   // 进入密码，默认是个纪念日日期
  gateHint: '再想想，那是我们开始的那一天',
},
```

`gate` 就是开场要输的密码：纯数字（日期）可以输全部或只输后四位，带字母的必须完全一致；留空则不弹锁。想改密码不用动源码——打开页面后在右侧「进入密码」里设。

开场默认还有一个「跳过」按钮，不输密码也能进，刚克隆下来的人不会被一个跟自己无关的日期卡住。不想要它就进右侧「进入密码」把「开场显示『跳过』按钮」关掉，之后只能凭密码进。万一密码忘了，网址后面加 `?demo=1` 还能进去把它改回来。

也可以打开页面后在右侧面板直接改「落款 / 在一起起始日 / 进入密码」，改完只存在本机浏览器，换电脑要重设。要在别人电脑上生效，就改源码里这几行再发过去。

## 目录结构

```
index.html        全部逻辑（渲染、形态、手势、图库、面板）
three.module.js   随仓库带的 three.js r160，断网也能起树
server.js         零依赖本地静态服务（node server.js）
server.ps1        没有 node / python 时的 PowerShell 兜底服务
启动.bat          Windows 一键：选运行时 → 起服务 → 开浏览器
docs/preview.jpg  本页预览图
```

## 网络与离线

- **three.js**：已随仓库放在同目录，页面优先读本地文件，读不到才回退 5 条 CDN。所以断网时树照样出来。
- **摄像头手势**：MediaPipe 的 wasm 与模型（约十几 MB）不适合塞进仓库，仍走 CDN。加载失败时页面会提示「手势模型加载失败（网络受限），鼠标键盘仍可用」，其余功能不受影响。
- **音乐**：默认用浏览器合成的音序，不下载音频文件。

## 隐私

- 照片只存在浏览器 IndexedDB（库名 `anniv-tree`），不上传服务器、不进 git
- `.gitignore` 已排除 `photos/`、`*.annivpack`、`dist/`
- 摄像头画面只做本地手势识别，不录制、不上传；浏览器会先弹权限确认，不给权限就退回鼠标操作
- 手势与摄像头要求安全上下文：`localhost` / `127.0.0.1` / `https://` 才可用

## `.annivpack` 格式

```
[4 字节大端：头长度][UTF-8 JSON 头][逐张：原图字节 + 缩略图字节]

头 = { "magic": "ANNIVPACK1", "v": 1,
       "items": [ { "id", "seq", "name", "f", "t" } ] }
```

`f` / `t` 是该张原图与缩略图的字节数，按 `items` 顺序在文件里连续排列。

## 常见问题

| 现象 | 处理 |
|---|---|
| 第一次打开被日期锁挡住 | 直接点「跳过」进；这个按钮默认常驻，可在右侧「进入密码」里关掉 |
| 密码设了又忘了 | 网址后面加 `?demo=1` 打开，进右侧「进入密码」重设 |
| 双击 `启动.bat` 窗口一闪就没了 | 仓库已用 `.gitattributes` 把 `.bat/.ps1` 固定为 CRLF，正常 `git clone` 没问题。若你是用别的工具导出、拿到的是 LF 结尾，重新克隆，或直接 `node server.js` 起服务 |
| 端口 8765 被占用 | `set PORT=xxxx && node server.js`（`启动.bat` 里的 `PORT` 同步改掉） |
| 页面停在 LOADING THREE.JS | 确认 `three.module.js` 和 `index.html` 在同一目录 |
| 摄像头一直不出现 | 浏览器地址栏给摄像头权限；必须 `localhost` 或 `https`；部分笔记本摄像头被其他程序占用 |
| 换电脑后照片没了 | 照片本来就不在 git 里，用「导出整库 / 导入整库」搬 `.annivpack` |
| 明明导入过，重开又空了 | 浏览器把 `localhost`、`127.0.0.1`、`file://` 当成几套互不相通的存储。固定用同一个地址打开，推荐始终 `http://localhost:8765` |
| 自己这台机器上双击打开，解锁日期对不上 | `file://` 下所有本地网页共用一份 `localStorage`，会带出你以前存过的配置。用右侧面板改回来，或清掉该来源的站点数据 |
| 手机上没有声音 | 移动端浏览器要求先点一下页面才会播放音频 |

## 许可

MIT，见 [LICENSE](LICENSE)。随仓库的 `three.module.js` 为 three.js r160（MIT，© 2010-2023 three.js authors）；MediaPipe Tasks 由 Google 提供（Apache-2.0），本仓库不打包其二进制。
