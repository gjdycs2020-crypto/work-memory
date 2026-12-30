# AGENTS.md

王潇君（潇君）的个人工作记忆仓库。**任何 agent 接入前先读完本文件。**

---

## 这个仓库解决什么问题

换 agent 时，新 agent 不需要读历史对话，只需要知道三件事：

1. 现在有哪些项目、各自进行到哪
2. 做过哪些关键决策、为什么这么定（避免推翻旧结论重来）
3. 哪些红线不能碰

原始对话记录**不入库**。这里只放蒸馏后的结论。

---

## 读取顺序

按序读完再动手：

| 顺序 | 文件 | 读它是为了 |
|---|---|---|
| 1 | `docs/CONVENTIONS.md` | 知道红线，别一上手就违规 |
| 2 | `docs/PROJECTS.md` | 知道有哪些项目、代码在哪 |
| 3 | `docs/STATE.md` | 知道每个项目当前卡在哪 |
| 4 | `docs/DECISIONS.md` | 知道哪些路已经走过，别再重复试 |
| 5 | `docs/CODEMAP.md` | 改代码前先查影响范围 |
| 6 | `docs/projects/<相关项目>.md` | 该项目的详细档案 |
| 7 | `memory/<最近日期>.md` | 最近几天发生了什么 |

**读完不要复述文档内容。** 用三句话说清：当前在做什么、下一步、有什么不能碰。

文档之间若互相矛盾，先指出来再问，不要自行脑补选一个。

---

## 写回规则

只有出现下列情况才更新本仓库，其余情况不要动：

| 触发条件 | 动作 |
|---|---|
| 技术选型 / 方案变更 | 追加 `docs/DECISIONS.md` |
| 项目进度变化 | 更新 `docs/STATE.md` |
| 新增或移动重要文件 | 更新 `docs/CODEMAP.md` |
| 维护单个项目的细节 | 只写 `docs/projects/<项目>.md`，**别碰汇总文件** |
| 用户明确说「交接」 | 以上全部执行，并追加 `memory/<今天>.md` |

写入要求：

- 只写结论，不写过程
- 不写「我帮你完成了」这类话
- 不复制大段代码
- 不贴报错原文

---

## 仓库运维

推送必须用包装脚本，原因见 `docs/DECISIONS.md`：

```bash
./scripts/push-all.sh          # 推 CNB + GitHub（推荐）
./scripts/push-all.sh fetch    # 两个远端都 fetch
./scripts/cnb-git.sh push      # 只推 CNB
```

- CNB（`origin`）：直接 `git push` 会返回 `Repository Not Found`。**这不是仓库不存在，是认证方式不对**，别去 CNB 后台查仓库
- GitHub（`github`，私有 `zhumeng2026/work-memory`）：走 Windows 凭证管理器已存凭证，直接 `git push github main`

---

## 禁止

1. 不得写入任何凭证、密钥、手机号、客户信息、内部报价
2. 不得把原始对话、大段日志提交进来
3. 不得擅自修改 `docs/CONVENTIONS.md` 中的红线条目，除非用户明确要求
