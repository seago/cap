# Milestone 验收

> 从 `DESIGN.md` §7 每个 milestone 的「验收」段落生成。
> 逐项勾选；全部勾选后写 `Accepted: YYYY-MM-DD`。
> 环境限制无法完成的项记为 `Deferred:` 并写明原因与补验方式。

## M0 · 骨架与全屏截图

- [x] 全新安装 → 引导授权
- [x] 关掉 Xcode 后 ⌘⇧2 仍能截图进剪贴板
- [x] 重建后权限不需要重新授予
  - 证据：自签身份 `Cap Local Signing`；重装 `/Applications/Cap.app` 后 `Screen recording permission: true`
- [ ] 重启系统后 ⌘⇧2 仍能截图进剪贴板
  - Deferred: 重启会中断当前会话与其他工作，不擅自重启用户机器
  - 补验：下次重启后启动 Cap，按 ⌘⇧2，确认 `Captured display` 日志与剪贴板 PNG

Accepted: 2026-11-08（deferred: 重启系统后 ⌘⇧2；不擅自重启用户机器，下次重启后补验）

### M0 支撑证据

- #01 菜单栏 App、`LSUIElement`、退出
- #02 ⌘⇧2 全局热键（20 次合成触发 20/20）
- #03 首次启动引导、深链、TCC 授权
- #04 全屏截图 → 剪贴板 PNG + TIFF，无光标、无 Cap 窗口
- #05 历史 `index.json` + `images/{uuid}.png`，重启读回
- #06 自签签名、安装到 `/Applications`、重建后 TCC 保持
- #07 「重新启动 Cap」真实拉起新实例

## M1 · 选区层

- [x] 多屏覆盖层、压暗、十字准星、窗口高亮、尺寸标签（单屏验证）
- [x] 拖动 / 单击 / 空格 / Enter / Esc；3pt 阈值
- [x] 区域截取（15.2 跨屏 API）
- [x] 窗口截取（含阴影；Option 不带）
- [x] 全屏（鼠标所在屏）
- [x] 截取即进剪贴板 + 历史
- [x] 排除自身窗口（三种截图类型均无覆盖层）
- [x] 20 次连续截取稳定（20/20，0 失败）
- [ ] 双屏环境连续 20 次区域 / 窗口截取，输出不含 Cap 自己的 UI
  - Deferred: 本机只有一块显示器（1920x1080）
- [ ] 跨屏选区尺寸正确
  - Deferred: 同上
- [ ] 撤销/恢复屏幕录制权限的 live 验证
  - Deferred: 需要管理员授权，可能中断会话

Accepted: 未验收（deferred: 多屏两项、TCC 撤销两项）

## M2 · 编辑器

- [x] 冻结面板、就地工具条、边缘翻转（定位纯函数 5 项测试；实机外观待解锁验收）
- [x] 标注数据模型与撤销/重做（12 项测试）
- [x] 渲染器：9 种工具 + 裁剪（12 项逐像素测试；独立 CLI 肉眼核对）
- [x] 画布交互与坐标换算（11 项测试）
- [x] 文字工具与中文输入法支持（4 项测试；IME 实机待解锁）
- [x] 输出：Enter/⌘C 复制、⌘S 保存、Esc 保留原图、历史替换（15 项测试）
- [x] 性能：3840x2400 + 20 标注渲染 3.7ms
- [x] 标准组每个工具各画一次并依次 Enter 输出（矩形/箭头/直线/画笔/高亮/马赛克/序号/文字/裁剪实机验证）
- [x] 撤销 10 步 / 重做 10 步（实机 10 撤销 + 3 重做）
- [x] 中文文本渲染正确（`你好 Cap 中文`）；输入法组词需人工手测一次
- [x] 编辑器打开时再按 ⌘⇧2 被忽略，无重入
- [x] Enter 复制标注版 / ⌘S 保存到 `~/Pictures/Screenshots/` / Esc 保留原图（实机验证）
- [ ] 重名保存不覆盖、只读目录失败提示（仅单测覆盖，未做破坏性实机测试）

Accepted: 2026-11-08（deferred: 只读目录失败提示；输入法组词人工确认一次）

## M3 · 产品表面

- [x] 菜单栏 popover：权限状态、最近 8 张缩略图、全部截图、设置、退出
- [x] 历史窗口：网格、预览（Esc 关闭）、复制、Finder 显示、删除、清空、空状态
- [x] 缩略图（320px JPEG）与 100 张剪枝（105 → 100，最旧文件删除）
- [x] 设置：保存目录、PNG/JPEG、登录自启（SMAppService），持久化到 UserDefaults
- [x] App 图标（由 `Scripts/make-app-icon.py` 生成）已进 bundle
- [x] 菜单栏权限警示态、保存成功 1s 对勾
- [x] 构建 + 129 项测试全绿；`/Applications/Cap.app` 已更新
- [x] [manual] popover 外观与点击复制、右键菜单、外点收起
- [x] [manual] 历史窗口网格/预览/复制/Finder/删除/空态/清空确认
- [x] [manual] 设置生效：改目录后 ⌘S 落盘、切 JPEG 保存 .jpg、登录自启开启且登录项存在
- [x] [manual] Finder 中 App 图标正确
- [ ] [manual] 重启后登录自启仍在（Deferred: 未重启）
- [ ] [manual] 首次启动引导重新触发（Deferred: 权限已授权）

Accepted: 2026-11-08（deferred: 重启后自启验证、首次启动引导重触发、真正清空全部历史）

## M4 · v1.1（滚动截图 / OCR / 贴图 / 上传）

- [x] 滚动长截图：⌘⇧7 框选 → 自动滚动 → 拼接 → 编辑器；Chrome 长页实测 1100x2625 无错位；Esc 中止；到底/不可滚动有明确提示
- [x] 滚动所需「辅助功能」权限：首次失败弹系统授权提示，授权后 AXRaise 目标窗口 + HID 滚动稳定工作
- [x] OCR：Vision 本地中英识别；历史右键「识别文字」→ 复制文本 + 写回 `ocrText`
- [x] 测试 157 项全绿；`/Applications/Cap.app` 已更新
- [x] 快捷键设置：popover 内录制三个全局热键（截图/滚动截图/贴图穿透切换），持久化、冲突提示、录制期间临时注销
- [x] 贴图钉屏：编辑器 ⌘T / 历史右键「贴到屏幕」→ 无边框浮窗；拖动/滚轮缩放/双击复位/Esc 关闭/右键复制与穿透；⌥⌘P 全局穿透切换；默认不进截图
- [x] 自定义快捷键：popover 设置区录制三个全局热键，持久化 + 冲突提示 + 录制期间临时注销
- [x] 修复：popover 离菜单栏过远（固定 contentSize 导致收缩时顶部下移）；多热键 Carbon 回调吞事件
- [x] 上传/分享：用户自定义 HTTP 端点（multipart + 可选鉴权），历史右键/编辑器上传，成功 URL 进剪贴板并写回历史；未配置隐藏、失败不丢历史；`Scripts/mock-upload-server.py` 本地验收
- [x] v1.1 验收汇总（#32）：2026-11-10 通过，191 项测试 + 全功能实机回归；报告见 `.scratch/cap-v1/acceptance-v1.1.md`

Accepted: **v1.1 整体验收通过（2026-11-10）** —— 滚动截图 / OCR / 贴图 / 自定义快捷键 / 多语言 / 上传全部 Accepted；6 项 Deferred（不阻塞）

## v1.1 交付状态

- 安装：`/Applications/Cap.app`（Universal, 0.1.0）
- 最新提交：`5bf9a44 docs(upload)`；功能提交 `67e8407 feat(upload)`
- 测试：191 项全绿；验收报告 `.scratch/cap-v1/acceptance-v1.1.md`
- **v0.1.0 已发布**：GitHub Actions（`macos-26` runner）自动完成 test → Universal 构建 → Release，附件含 dmg + zip + SHA256
  - Release: <https://github.com/seago/cap/releases/tag/v0.1.0>
  - 发布流程：`git tag -a v0.1.1 -m ... && git push origin v0.1.1`（workflow 幂等，可重复运行）

## M5 · 多语言与文档（2026-11-10）

- [x] #34 三语界面（zh-Hans / en / zh-Hant）：String Catalog + 124 key 翻译；AppKit 字符串全部 `String(localized:)`；快捷键提示改为读取实际设置
  - Auto: `LocalizationTests` 5 项（三语言资源齐全、关键 key、占位符一致）+ 全量 177 项测试；Release 安装包含 en/zh-Hant lproj
  - Manual: 英文界面截图已验证；zh-Hant 与系统语言切换的 GUI 验收因锁屏暂时 Deferred（解锁后补测）
- [x] #35 项目文档双语：README.en.md、DESIGN.en.md 全文 + 中英互链；GLOSSARY/NOTES 补本地化术语与流程

## M6 · 用户反馈修复

- [x] #36 贴图钉屏：切换窗口/切 Space/全屏后不再消失（`hidesOnDeactivate = false`）；右上角增加常驻关闭按钮；新增 2 项窗口行为测试（193 项全绿）
- [x] #37 截图时自动关闭历史窗口（⌘⇧2 / ⌘⇧7 开始前收起历史窗口 + popover，避免挡住选区或被截入画面）；新增 2 项测试（195 项全绿）
- [x] **v0.1.1 已发布并确认**（2026-11-13）：版本号 0.1.1 / build 2，CHANGELOG 自动带进 Release notes；GitHub Actions 全绿，Release 已包含 dmg + zip + SHA256
  - Release: <https://github.com/seago/cap/releases/tag/v0.1.1>
  - 发版流程已固化：改 `MARKETING_VERSION` + `CHANGELOG.md` → `git tag -a vX.Y.Z` → `git push origin vX.Y.Z`
- [x] **v0.1.2 已发布**（2026-12-16）：版本 0.1.2 / build 3；包含 #37 截图时自动关闭历史窗口修复
  - Release: <https://github.com/seago/cap/releases/tag/v0.1.2>

## 文档

- [x] README：功能、快捷键表、权限、项目结构、故障排查、支持的 Mac
- [x] DESIGN：v1.1 状态、快捷键默认值、辅助功能权限、§6.2 实际 settings key、M4 状态、§10 实现结论
- [x] NOTES：实现笔记（构建/TCC/技术坑/快捷键存储）
- [x] GLOSSARY.md + docs/adr/（滚动截图方案、快捷键录制方案）
- 最后更新：2026-11-09
