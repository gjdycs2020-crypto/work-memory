# 提示词模板

复制粘贴用。仓库固定路径：`D:/work-memory`

---

## 1. 开场（新 agent 第一句）

> 先读 `D:/work-memory/AGENTS.md`，按里面的顺序读完 `docs/`。
> 读完不要复述文档内容。用三句话说清：各项目当前在做什么、下一步是什么、有哪些红线不能碰。
> 文档之间有矛盾就先指出来，不要自己挑一个执行。

---

## 2. 收尾（这个会话产生了值得留存的东西）

> 交接。按 `D:/work-memory/AGENTS.md` 的写回规则更新文档：
> 1. 进度变了 → 改 `docs/STATE.md`
> 2. 有技术选型或方案变更 → 往 `docs/DECISIONS.md` 追加（含否决了什么）
> 3. 动了重要文件 → 改 `docs/CODEMAP.md`
> 4. 往 `memory/今天日期.md` 追加 5 条以内结论
> 只写结论，不写过程，不写「我帮你完成了」，不贴报错原文。
> 写完执行：`cd D:/work-memory && git add -A && git commit -m "handoff: <一句话>" && ./scripts/cnb-git.sh push`

---

## 3. 里程碑（一个阶段做完了）

> 这一阶段完成。把 `docs/STATE.md` 里已完成的部分压成一段放进「历史」区，正文只留当前有效状态。
> 检查 `docs/DECISIONS.md` 有没有漏记的决策，补上。

---

## 4. 紧急上下文（临时让 agent 快速了解某件事）

> 只读 `D:/work-memory/docs/STATE.md` 和 `docs/CONVENTIONS.md`，然后回答我的问题。不要改动任何文件。

---

## 5. 让另一个环境的 agent 上报项目档案

贴给别的 WorkBuddy 窗口、Codex、Cursor 用。**它只需要写自己那个项目文件，不碰汇总文件。**

> 你现在负责的项目，把信息上报到我的记忆仓库，供以后所有 agent 读取。
>
> 仓库路径：`D:/work-memory`
>
> **第一步，先读规则**：
> 1. `D:/work-memory/AGENTS.md`
> 2. `D:/work-memory/docs/projects/README.md`
> 3. `D:/work-memory/docs/projects/_template.md`
>
> **第二步，写档案**：照 `_template.md` 的结构，创建或更新 `D:/work-memory/docs/projects/<项目名>.md`。
> 项目名用你当前工作目录的文件夹名，小写。
>
> **要求**：
> - 只写结论。不写过程、不写「已完成」清单、不贴代码、不贴报错原文
> - 「红线」和「已知坑」两节最重要，写清楚什么绝对不能动、踩过什么坑
> - 读不到的信息就写「未知」，**不要编**
> - 禁止写入任何密钥、令牌、手机号、客户姓名、内部报价
>
> **第三步，推送**（必须用这个脚本，直接 `git push` 会报 `Repository Not Found`）：
> ```bash
> cd D:/work-memory
> ./scripts/cnb-git.sh pull --rebase origin main
> git add -A && git commit -m "project: <项目名> 档案"
> ./scripts/cnb-git.sh push
> ```
>
> **不要修改** `STATE.md`、`PROJECTS.md`、`CODEMAP.md`、`DECISIONS.md`、`AGENTS.md`。这些是汇总文件，由人合并。

---

## 什么时候**不用**说交接

下面三种情况直接跳过，不要污染文档：

- 纯查询：问 API 怎么写、报错什么意思
- 一次性脚本：跑完就扔
- 闲聊、试错、没结论的讨论

判断标准：**会不会有下次还要用到的结论？** 没有就不交接。
