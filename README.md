# 项目说明

这是王潇君（潇君）的**跨 agent 工作记忆仓库**。

作用：换 agent（WorkBuddy / Claude Code / Codex / Cursor 等）时，新 agent 读一遍就能接手，不需要回放历史对话。

## 怎么用

- **agent 接入**：直接读 `AGENTS.md`，它会告诉你读什么、按什么顺序读
- **人看**：`docs/STATE.md` 看各项目进度，`docs/DECISIONS.md` 看定过什么方案
- **交接**：对 agent 说「交接」，它会更新文档并提交

## 结构

```
AGENTS.md            入口，agent 必读
docs/
  CONVENTIONS.md     工程铁律 + 项目红线
  PROJECTS.md        项目清单
  STATE.md           当前状态
  DECISIONS.md       决策日志（含否决方案）
  CODEMAP.md         文件地图与影响范围
  PROMPTS.md         提示词模板（开场/交接/里程碑）
memory/
  YYYY-MM-DD.md      每日流水，只记结论
```

## 推送方式

```bash
./scripts/push-all.sh          # 推 CNB + GitHub（推荐）
./scripts/cnb-git.sh push      # 只推 CNB
```

| 远端 | 地址 | 认证 |
|---|---|---|
| `origin` | `https://cnb.cool/zhumeng-2026/work-memory.git` | 只认 Bearer，走 `scripts/cnb-git.sh` |
| `github` | `https://github.com/gjdycs2020-crypto/work-memory.git` | GCM 已缓存账号 `gjdycs2020-crypto` 的凭据，直接 `git push github main` |

CNB 直接 `git push` 会报 `Repository Not Found`（实际是认证问题，不是仓库不存在）。详见 `docs/DECISIONS.md`。

## 不入库的内容

原始对话记录、密钥凭证、WorkBuddy 本地会话缓存。原因见 `docs/DECISIONS.md` 第一条。
