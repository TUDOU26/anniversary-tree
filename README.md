# 纪念日 · Anniversary Tree

一个单文件的 Three.js 粒子树网页：树上挂的不是装饰球，是你自己的照片。
零构建、零依赖，`index.html` 就是全部；照片只写进本机浏览器，不经过任何服务器。

## 它能做什么

- **9 种粒子形态**：圣诞树 / 爱心 / 花 / 土星 / 烟花 / 地球 / 千里江山 / 昙花 / 星环，形态之间渐变切换
- **摄像头手势**（MediaPipe Hands）：握拳聚拢、张开散成星河、捏合翻开下一张照片、五指开合触发光晕
- **照片上树**：整批导入本地相册，缩略图拼进图集贴在枝条上；点开大图、左右翻页、随机或顺序
- **整库打包 `.annivpack`**：一次导出全部照片，换电脑或换浏览器拖回去即恢复（本地文件，全程不上传）
- 内置音乐盒、落雪、灯光与氛围色，右侧参数面板可调，所有改动存在本机 `localStorage`

## 怎么跑

1. 双击 `启动.bat`
   - 有 node 用 `node server.js`；没有就用 `python -m http.server`；两个都没有时自动改用 Windows 自带的 PowerShell 服务（`server.ps1`）
2. 浏览器自己打开 <http://localhost:8765>
3. 右侧「照片库」→ 选择文件夹，或把图片直接拖进页面
4. 换到另一台电脑：旧机器点「导出整库」得到一个 `.annivpack`，新机器点「导入整库」选中它
   - 想彻底免手动：把这个文件命名为 `gallery.annivpack` 放在 `index.html` 同目录，本地打开时会自动静默导入（只在 `localhost` / `127.0.0.1` 生效，公网部署不会触发）

## 改成你自己的

在 `index.html` 里搜 `text: {`，改这几行就够用：

```js
text: {
  title: 'Happy Anniversary',
  caption: '致 TA · 三周年快乐',      // 树上的落款 + 大图页脚
  startDate: '2022-01-01',            // 「在一起多少天」的起点
  gate: '20250101',                   // 开场解锁日期（就是密码）
  gateHint: '再想想，那是我们开始的那一天',
},
```

也可以打开页面后在右侧面板直接改「落款 / 在一起起始日 / 解锁日期」，改完只存在本机。

## 隐私

- 照片只存在浏览器 IndexedDB（库名 `anniv-tree`），不上传服务器、不进 git
- `.gitignore` 已排除 `photos/`、`*.annivpack`、`dist/`
- 摄像头画面只做本地手势识别，不录制、不上传

## `.annivpack` 格式

```
[4 字节大端：头长度][UTF-8 JSON 头][逐张：原图字节 + 缩略图字节]

头 = { "magic": "ANNIVPACK1", "v": 1,
       "items": [ { "id", "seq", "name", "f", "t" } ] }
```

`f` / `t` 是该张原图与缩略图的字节数，按 `items` 顺序在文件里连续排列。

## 运行时依赖

three.js r160 与 MediaPipe Hands 从 CDN 动态加载（内置多条 CDN 回退）。
把 `three.module.js` 放到 `index.html` 同目录即可离线打开。
