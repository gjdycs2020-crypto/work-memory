# WorkBuddy 自动签到与成长计划（wb-daily-checkin）

> **本文件是索引。** 权威文档：`C:/Users/ASUS/.workbuddy/skills/wb-daily-checkin/SKILL.md`
> 最后更新：2026-12-30（据 12-07 ~ 12-22 各会话工作日志整理）

## 是什么

一个自建的 WorkBuddy 技能，每天定时完成：

1. 客户端「Buddy 加油站」**签到**，领积分
2. **成长计划**任务：连登兑换、抽奖、开盲盒、派猫猫旅行
3. **连登保活**：每天在专属会话「每日打卡」发一条最小 AI 对话（**点签到不算「使用 WorkBuddy」**，不发对话连登会清零）
4. 把结果和积分余额推送到企业微信群

## 代码位置

`C:/Users/ASUS/.workbuddy/skills/wb-daily-checkin/`

| 文件 | 作用 |
|---|---|
| `SKILL.md` | 权威说明（架构、铁律、排查） |
| `scripts/checkin.py` | 主入口 |
| `scripts/cdp.py` | 主页面 CDP：签到点击、余额读取、端口自愈 |
| `scripts/growth.py` | 成长计划：探测 + 执行 |
| `scripts/streak.py` | 连登保活（专属会话 `575d038a-42d6-48e0-808e-5354aa6cee2b`） |
| `task-daily.xml` | 计划任务定义（3 个每日触发器 09:00 / 15:00 / 21:00） |
| `lib/` | 自带依赖 uiautomation / comtypes / websocket |

运行状态数据：`%LOCALAPPDATA%\WorkBuddyAutoCheckin\`（state.json、travel-count.json、streak.json）

## 运行方式（12-22 后）

- 计划任务 `WorkBuddyDailyCheckin`：每天 **09:00 / 15:00 / 21:00** 三次，Action 为 `pythonw.exe scripts\checkin.py`（无黑框）
- **每天只成功签到一次**：`state.json` 的 `checked_in` 只有「领取成功 / 今日已领取」才置 true；当天已成功 → 后续轮次只做成长 + 连登保活；`--force` 可强制重跑
- 依赖 `--remote-debugging-port=9222`。**客户端每次升级都会丢这个参数**，靠 `repair_cdp()` 自愈重启兜底

## 关键坑（全部都踩过，别再踩）

| 现象 | 根因 |
|---|---|
| 升级后所有 python 脚本报 `ModuleNotFoundError` | 客户端自带 python 被替换；已改为系统 3.14 + 自带 `lib/` |
| 计划任务某天起再也不跑，但显示 Ready | `New-ScheduledTaskTrigger -Once` 生成的是 TimeTrigger，重复窗口过期即永久失效。必须 `CalendarTrigger + ScheduleByDay` |
| 客户端 5.12.3 起 UIA 通道失效 | UIA 树只有 6 层、无 automationId。只剩 CDP 通道 |
| 点了浮卡没反应 / 抽奖转盘卡住 | 影子 DOM 里 `Input.dispatchMouseEvent` 打不到，要用原生 `button.click()`；窗口被遮挡时 rAF 冻结，需置顶（不抢焦点）或缩小窗口 |
| 签到按钮「点了没点」 | 代码里 `JS_CLICK_CARD` 被后一行 `JS_READ_CARD` 覆盖，变成只读 |
| 升级后签到停摆 | 5.13.x 主进程是 `WorkBuddy-app.exe`，旧自愈只杀 `WorkBuddy.exe`，杀不到 |
| 升级到 5.13.1 后抽奖崩溃 | 面板刚打开时 `layoutViewport=0×0`，点击被静默丢弃；需等布局非 0 再点 |
| 旅行奖励永远领不到 | 旅行是两步（派出 + 领取）；`probe()` 只把 `arrived` 列入待办，`idle` 永远不派出 → 死代码 |
| 抽奖「done=true」其实没抽 | 抽奖也是两步（banner 打开转盘 + 中心 START），成功判据要看次数下降 |
| 连登在 12-16 清零 | 只要没发过对话，点签到不算活跃；已加连登保活 |
| 任务模式会话发「每日打卡」反而跑起脚本 | 会话是任务模式，AI 把消息当任务执行。保活消息必须写死「只回复收到，不要调用任何工具/技能/命令」 |
| pythonw 下无日志 | pythonw 的 stdout/stderr 为 None → 已重定向到 `logs\console.log` |
| PowerShell 写 BOM 导致 state 读空重复签到 | `load_json` 已改 `utf-8-sig` |
| bash 沙箱里启动客户端失败 | 沙箱拦截日志写入；改用计划任务或系统终端启动 |

## 红线

1. **窗口不抢焦点**：置顶用 `SetWindowPos` + `SWP_NOACTIVATE`
2. **不碰登录凭证**
3. **不刷成长任务的「浏览/停留」**：能量靠人工
4. 群消息误报要立刻更正（历史上误发过两次失败消息）
5. 客户端升级后必须先跑 `--selftest` / `--tasks-probe` 复测选择器
