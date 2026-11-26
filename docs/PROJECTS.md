# 项目清单

> 本表是索引，详细内容在各档案文件里。
> 路径以本机实际扫描为准，`D:/FengKeFu` 与 `D:/fengkefu` 是同一目录（Windows 不区分大小写）。
> 最后更新：2026-11-26

## 已建档（8 个）

| 项目 | 一句话说明 | 技术形态 | 代码路径 | 档案 |
|---|---|---|---|---|
| 千牛 AI 客服 | 淘宝客服自动回复 + 留资引导，UIA 底层已封版 | Python 3.14 + UIA | `D:/FengKeFu` | [fengkefu.md](projects/fengkefu.md) |
| 千牛自动回复（C#） | 关键词→话术→发回，做成安装包给客服 | C# | `D:/千牛智能机器人/QnAutoReply` | [qn-autoreply.md](projects/qn-autoreply.md) |
| 万相台优化助手 | 阿里万相台投放数据优化 | 浏览器插件 | `E:/wanxiangtai-plugin` | [wanxiangtai-plugin.md](projects/wanxiangtai-plugin.md) |
| 运营部月度汇报 PPT | 脚本生成 PPT，含业务叙事方法 | Node + pptxgenjs + Python | 技能 `monthly-report-ppt`，产出 `F:/各渠道运营整理/淘宝/周报月报/月报` | [monthly-report-ppt.md](projects/monthly-report-ppt.md) |
| 赢战AI | 淘宝 AI 电商运营培训，四天课程，已发布在线 | 网页 + 课件 | `E:/赢战AI` | [yingzhan-ai.md](projects/yingzhan-ai.md) |
| 成都中考体育 | 市场洞察与运营方案，网页版 PPT | 网页 + 生成脚本 | `E:/成都中考体育` | [chengdu-zhongkao-tiyu.md](projects/chengdu-zhongkao-tiyu.md) |
| 店小蜜聊天记录提取 | 抓客服真实对话做训练集，喂给千牛机器人 | Python + CDP WebSocket | `F:/各渠道运营整理/天猫旗舰店/店小蜜` | [dianxiaomi-capture.md](projects/dianxiaomi-capture.md) |
| 每月绩效核对 | 提成逐笔核对，出纳漏算追加 | Python + Excel（技能） | 技能 `commission-reconcile`，数据 `F:/CRM/数据导出` | [commission-reconcile.md](projects/commission-reconcile.md) |

## 未建档（找不到代码位置，待确认）

| 项目 | 说明 | 状态 |
|---|---|---|
| LUNAVIA Factory | AI 女装品牌工业化生产系统 | 四个盘都没扫到对应仓库。是没做版本控制，还是已废弃？ |
| 客服培训系统 | Electron 桌面客户端 | 同上 |
| 金融数据管道 | 每日采集行情，akshare + 腾讯云 SCF | 同上 |
| AI 女装电商视频教学 | 内容型产品 | 无代码仓库，正常 |

> `E:/QianniuAgent` 用户明确表示**不用建档**，跳过。

---

## 关联关系

**客服线（三个项目，别搞混）**

```
店小蜜聊天记录提取（采集真实对话）
        ↓ 产出训练数据
   fengkefu（Python，实时回复 + 留资，功能最全）
        ↓ 简化交付
   QnAutoReply（C#，做成 exe 给客服装机用）
```

- `fengkefu` 和 `QnAutoReply` 的**分工关系未经用户确认**，属推测。可能并存，也可能新旧两代
- `E:/QianniuAgent` 也是千牛相关，但用户明确不建档

**其他**

- 月度汇报 PPT 与 `F:/各渠道运营整理/淘宝/周报月报/` 数据同源
- 每月绩效核对的数据源 `F:/CRM/数据导出` 与店小蜜无关，别混

---

> 新增项目：在 `projects/` 建档案，然后在本表追加一行。**不要只改本表**，那样 agent 读不到细节。
