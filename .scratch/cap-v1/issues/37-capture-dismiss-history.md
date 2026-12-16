# 37 · 截图时自动关闭历史窗口

Milestone: M6
Status: done
Type: bugfix

## 反馈

> 如果打开了历史窗口，按下截图快捷键后，历史窗口会出现在桌面窗口之上，影响截图。是否可以在截图的时候自动将历史窗口关闭掉？

## 根因

`beginSelection()` / `beginScrollSelection()` 只展示选区覆盖层，没有收起已打开的历史窗口。历史窗口是 Cap 的普通窗口，
按热键激活 Cap 时会排到其它桌面窗口之上，既挡住所选区域，也会被截进画面（或干扰窗口命中）。

## 修复

- `HistoryWindowController.dismissForCapture()`：关闭预览窗口 + 关闭历史窗口（控制器保留，下次 `present()` 复用同一窗口）。
- `AppDelegate.dismissFloatingWindowsForCapture()`：在 ⌘⇧2 选区与 ⌘⇧7 滚动选区开始前调用 —— 收起历史窗口 + 菜单栏 popover。
- 新增 `HistoryWindowDismissTests`：dismiss 后不可见、可复用同一窗口重新打开、隐藏状态下调用安全。

## 验证

- [x] [auto] 全量测试通过（新增 2 项）
- [x] [manual] 打开历史窗口 → 按 ⌘⇧2：历史窗口立即关闭，选区覆盖层干净；截图/取消后不再自动弹出
- [x] [manual] 打开历史窗口 → 按 ⌘⇧7：同样关闭
- [x] [manual] 重新从 popover 打开历史窗口仍正常（同一窗口复用）

## Runs

### 2026-12-16 10:03 · run 1

- Auto: 全量 195 项测试通过（新增 `HistoryWindowDismissTests` 2 项：dismiss 后不可见、同一窗口可重新 present、未打开时调用安全）
- Manual: 历史窗口打开 → ⌘⇧2：日志 `History window dismissed for capture`，历史窗口 `onscreen=false`，选区覆盖层出现 ✅
- Manual: 历史窗口打开 → ⌘⇧2 → 拖选 500×400 → Enter：剪贴板/历史得到 500×400 截图，画面为下层桌面内容、不含历史窗口 UI ✅（历史 28→29 条）
- Manual: 历史窗口打开 → ⌘⇧7：同样先关闭历史窗口再出滚动选区；Esc 取消历史窗口保持关闭 ✅
- Manual: 取消/完成后再从 popover 打开历史：复用同一窗口正常显示 ✅
