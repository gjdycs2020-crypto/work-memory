# 项目档案目录

一个项目一个文件，文件名用项目目录名的小写：`fengkefu.md`、`qn-autoreply.md`。

## 为什么这样拆

可能有多个 agent 同时往这个仓库写。如果都去改 `../STATE.md`、`../PROJECTS.md`，必然冲突。

所以：**各写各的项目文件，汇总文件由人手动合并。**

## 写入规则

1. 只写你自己负责的那个项目文件。**不要动**：
   - `../STATE.md`
   - `../PROJECTS.md`
   - `../CODEMAP.md`
   - `../DECISIONS.md`
   - `../../AGENTS.md`
2. 文件不存在就照 `_template.md` 新建
3. 已存在就在原文件上改，不要追加副本、不要另起一节「补充」
4. 只写结论，不写过程，不贴代码，不贴报错原文
5. 禁止写入任何凭证、密钥、手机号、客户姓名、内部报价

## 推送

**必须用包装脚本。CNB 的 git 只认 Bearer 认证，直接 `git push` 会报 `Repository Not Found` —— 那是认证问题，不是仓库不存在，别去后台反复查。**

```bash
cd D:/work-memory
./scripts/cnb-git.sh pull --rebase origin main
git add -A && git commit -m "project: <项目名> 档案"
./scripts/cnb-git.sh push
```

先 pull 再写再推，避免和另一个 agent 的提交打架。
