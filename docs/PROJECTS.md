# 项目清单

> 本表是索引，详细内容在各档案文件里。
> 路径以本机实际扫描为准，`D:/FengKeFu` 与 `D:/fengkefu` 是同一目录（Windows 不区分大小写）。
> 最后更新：2026-12-30

## 已建档（12 个）

| 项目 | 一句话说明 | 技术形态 | 代码路径 | 档案 |
|---|---|---|---|---|
| 千牛 / 闲鱼 AI 客服（蜂客服） | 客服自动回复 + 留资引导。**老线 0.2.28 在 `D:/FengKeFu`；新线 1.2.x / 2.0.x 在 `D:/FengKeFu-Next`** | Python + UIA / 独立工作台 | 两个目录，见档案 | [fengkefu.md](projects/fengkefu.md) |
| 千牛自动回复（C#） | 关键词→话术→发回，做成安装包给客服 | C# | `D:/千牛智能机器人/QnAutoReply` | [qn-autoreply.md](projects/qn-autoreply.md) |
| **千牛聊天记录采集** | **采千牛客服真实对话做留资统计 + 训练素材** | **Python + Chrome CDP 9333 + mtop 接口** | **本机无代码，CNB `qianniu-capture`** | [qianniu-capture.md](projects/qianniu-capture.md) |
| 店小蜜问答采集 | 采店小蜜后台问答对做训练集 | Python + CDP 9333 | `F:/各渠道运营整理/天猫旗舰店/店小蜜` | [dianxiaomi-capture.md](projects/dianxiaomi-capture.md) |
| 万相台优化助手 | 阿里万相台投放数据看板 + 操作记录 | Chrome 扩展 + Node 本地服务 | `E:/wanxiangtai-plugin`（台账在 `D:/WorkBuddy/2026-09-07-15-51-05`） | [wanxiangtai-plugin.md](projects/wanxiangtai-plugin.md) |
| **阿里妈妈线索监控** | **盯三店铺新线索，抓手机号明文推企微** | **Python + Chromium + 阿里云服务器** | **资料库附件 zip + 服务器 `/opt/alimama-bot`** | [alimama-lead-monitor.md](projects/alimama-lead-monitor.md) |
| 运营部月度汇报 PPT | 脚本生成 PPT，含业务叙事方法 | Node + pptxgenjs + Python | 技能 `monthly-report-ppt`，产出 `F:/各渠道运营整理/淘宝/周报月报/月报` | [monthly-report-ppt.md](projects/monthly-report-ppt.md) |
| 赢战AI | 淘宝 AI 电商运营培训，四天课程，已发布在线 | 网页 + 课件 | `E:/赢战AI` | [yingzhan-ai.md](projects/yingzhan-ai.md) |
| 成都中考体育 | 市场洞察与运营方案，网页版 PPT | 网页 + 生成脚本 | `E:/成都中考体育` | [chengdu-zhongkao-tiyu.md](projects/chengdu-zhongkao-tiyu.md) |
| 每月绩效核对 | 提成逐笔核对，出纳漏算追加 | Python + Excel（技能） | 技能 `commission-reconcile`，数据 `F:/CRM/数据导出` | [commission-reconcile.md](projects/commission-reconcile.md) |
| 跨境电商出口税务合规 | 出口报关选型 + 退税咨询，业务知识资产 | 文档型（非代码） | `D:/WorkBuddy/2026-11-19-13-17-46` | [cross-border-tax.md](projects/cross-border-tax.md) |
| WorkBuddy 自动签到与成长计划 | 每日签到 + 成长任务 + 连登保活 + 企微汇报 | WorkBuddy 技能 + CDP + Windows 计划任务 | `C:/Users/ASUS/.workbuddy/skills/wb-daily-checkin` | [wb-daily-checkin.md](projects/wb-daily-checkin.md) |

## 暂不建档（用户 2026-11-26 明确说「先不管」）

| 项目 | 说明 |
|---|---|
| LUNAVIA Factory | AI 女装品牌工业化生产系统 |
| 客服培训系统 | Electron 桌面客户端 |
| 金融数据管道 | 每日采集行情，akshare + 腾讯云 SCF |
| AI 女装电商视频教学 | 内容型产品，无代码仓库 |
| QianniuAgent | `E:/QianniuAgent`，同样是千牛相关，用户明确不建档 |

> 前四个四个盘都没扫到代码目录，**可能已废弃，也可能没做版本控制**。等用户想起来再说，别再花时间找。

---

## 关联关系

**客服线（四个项目，最容易搞混，务必分清）**

```
【采集层】两个不同的源头，代码不共用
  qianniu-capture       千牛「聊天记录查询」→ 客服真实对话 → 留资统计 + 训练素材
  dianxiaomi-capture    店小蜜后台 → 问答对 → 训练集
        ↓ 产出喂给
【回复层】
  fengkefu（Python，实时回复 + 留资引导，功能最全，UIA 已封版）
        ↓ 简化后交付
  QnAutoReply（C#，关键词→话术→发回，做成 exe 给客服装机用）
```

- 两个采集项目的关键区别：`qianniu-capture` 采**人工客服对话**（含手机号，能算留资率）；`dianxiaomi-capture` 采**店小蜜机器人问答**（做话术训练）
- 两者都用 Chrome 调试端口 9333，但**各自独立启动、独立 profile**，别同时跑
- `fengkefu` 和 `QnAutoReply` 的分工关系**未经用户确认**，属推测
- `E:/QianniuAgent` 也是千牛相关，用户明确不建档，且 `analytics/` 目录是空的

**其他**

- 月度汇报 PPT 与 `F:/各渠道运营整理/淘宝/周报月报/` 数据同源
- 每月绩效核对的数据源 `F:/CRM/数据导出` 与店小蜜无关，别混

**阿里妈妈 / 万相台：两个项目，别混**

| | 万相台优化助手 | 阿里妈妈线索监控 |
|---|---|---|
| 目的 | 看投放数据、记操作、算效果 | 抓客户电话号码推微信 |
| 形态 | Chrome 扩展 + Node 本地服务 | Python + 服务器 systemd 服务 |
| 数据 | 计划/单元/关键词/地域报表 | 线索列表 + 手机号明文 |
| 跑在哪 | 你的电脑 | 阿里云轻量服务器（24 小时） |

- 两者都访问阿里妈妈后台，但**代码零共用、目的完全不同**
- 万相台台账目录里的 `阿里妈妈-全站接口总纲.md` 等文档是给插件用的，**不属于线索监控项目**

---

> 新增项目：在 `projects/` 建档案，然后在本表追加一行。**不要只改本表**，那样 agent 读不到细节。
