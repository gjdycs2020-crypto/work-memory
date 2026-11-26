# 阿里妈妈线索监控（alimama-lead-monitor）

> 由负责该项目的 agent 维护。只写结论，不写过程。
> 最后更新：2026-11-26（核对资料库文档，未登录服务器验证运行状态）

## 是什么

盯阿里妈妈客户工作台（`business.alimama.com/#/lead/pages/index`）三家店铺的线索列表。**只有新线索进来才推**，每条线索单独一条企业微信消息，必须带**手机号明文**（不是 `18*****9152` 这种脱敏值）。

推送格式固定 5 字段：

```
旺旺号：xxx
手机号：138xxxxxxxx
归属地：浙江省 杭州市
店铺：长沙扶摇财务
时间：2026-10-01 17:54:24
```

**别和万相台优化助手搞混**：那个是看投放数据的 Chrome 插件；这个是抓线索的电话号码推微信。两个都碰阿里妈妈，但目标、代码、部署完全不同。

## 技术形态

服务器跑无头环境，**每 300 秒一轮**：

```
你的电脑（家庭宽带 IP）              阿里云轻量服务器 47.97.184.255（杭州）
────────────────────                ─────────────────────────────────
① 一次性：本机 Chrome 登录 3 个账号
② 导出 Cookie → cookies/*.json
③ SSH 上传 ───────────────────────> ④ /opt/alimama-bot/data/cookies/
                                   ⑤ systemd 每 300 秒一轮：
                                      Xvfb + 有头 Chromium（独立指纹）
                                      → CDP 注入 Cookie
                                      → /lead/findLeadList.json 拉列表
                                      → /lead/getById.json?needViewText=true 取明文
                                      → 企业微信 webhook 推送
```

**为什么要在本机登录**：服务器 IP 是机房 IP，登录会撞滑块和验证码，风控很凶。所以改成「本机人工登录 + Cookie 同步到服务器」。你的电脑可以关机，服务器独立跑。

## 代码位置

| 项 | 值 |
|---|---|
| 源码 | **资料库附件 `alimama-monitor-source.zip`（53KB，已脱敏）** |
| 资料库文档 | 同一目录下 `01 · 项目笔记与接续说明.md`、`02 · 源码与配置清单.md` |
| 服务器部署路径 | `/opt/alimama-bot/` |
| systemd 单元 | `alimama-monitor.service`（active + enabled，开机自启） |
| 本机工具 | `local-tool/`（`login_one.py`、`upload_cookies.py`、`ssh_tool.py`） |
| 本机是否已有代码 | 【事实】2026-11-26 未在 D/E/F 三个盘扫到 `alimama_monitor.py`，**需从资料库下载附件** |

主程序 `alimama_monitor.py` 约 938 行，**纯标准库 + 自实现 WebSocket 客户端**（`ws_client.py`），不依赖 selenium/playwright。

## 三家店铺

| 账号标识 | 店铺 |
|---|---|
| `laoji` | 金财数云旗舰店:老己 |
| `ningjing` | 长沙扶摇财务:宁静 |
| `zhumeng` | 金财数云企业咨询:逐梦 |

## 当前状态

- **2026-10-01 18:55 已上线运行**，链路全线打通，Cookie 注入 fail=0
- **⚠️ 高风险待确认：Cookie 可能已过期**
  - 文档待办写着「建议 **2026-11-01** 检查一次 Cookie（一般 1~3 个月过期）」
  - **现在已是 11-26，过了 25 天，没人确认过**
  - 服务设计上 Cookie 失效会主动推企微告警。**先去看企微有没有收到告警**
- 待办：等第一条「全新」线索自然进来做端到端验证（10-01 那条是补发历史，不算）
- 可选优化：推送里加「线索来源」（接口已有 `mmSrcCname`）；加每日 20:00 新线索计数日报

## 怎么运维（三条场景，照资料库文档走）

**A. 只看状态 / 继续开发**
```bash
python ssh_tool.py "systemctl status alimama-monitor --no-pager"
python ssh_tool.py "tail -30 /opt/alimama-bot/logs/monitor.log"
```

**B. Cookie 过期，要续期**（最常见）
```bash
python login_one.py laoji      # 弹出 Chrome，手动登录 金财数云旗舰店:老己
python login_one.py ningjing   # 手动登录 长沙扶摇财务:宁静
python login_one.py zhumeng    # 手动登录 金财数云企业咨询:逐梦
python upload_cookies.py       # 上传并重启
```
**必须一个账号一条命令跑完**——浏览器在命令结束时会被回收，串着跑会失败。

**C. 手动补发某条线索**
```bash
cd /opt/alimama-bot && /usr/bin/python3 fix_resend.py "ningjing|6420085"
systemctl restart alimama-monitor
```

**排障工具**：`probe_plain.py`（探列表/详情字段，核心）、`probe_region.py`（探归属地）、`test_shop.py`（单店测试）
**已弃用**：`login_tool.py`、`vnc_login.sh`（服务器端登录那条路走不通，别回头试）

## 红线

1. **服务器密码、企微 webhook key、Cookie 这三样绝对不能写进任何文档或仓库**
   - 附件 zip 里已脱敏成 `<SERVER_PASSWORD>` / `<WECOM_WEBHOOK_KEY>`，真实值在服务器 `/opt/alimama-bot/data/config.json`
2. **推送出去的是客户真实手机号明文**，企微群和日志都算外泄面，别扩大范围
3. `fix_seen.py` 会**清空全部去重记录**，跑完下一轮会把所有历史线索重推一遍 —— **慎用，除非老板明确要**
4. 别在服务器上做任何店铺操作，监控是只读的
5. 改 Cookie 后必须重启服务才生效

## 已知坑

| 症状 | 原因 |
|---|---|
| 推送的手机号是 `18*****9152` | 取的是列表字段不是详情字段。必须走 `/lead/getById.json?needViewText=true` 拿明文 |
| 某条线索一直不出现 | 详情请求失败时**不登记**，留到下轮重试；详情确实不给明文的会跳过并登记（避免死循环）。查 `monitor.log` 对应轮次 |
| 历史线索哗哗往外推 | 首次运行保护丢了。去重键 `__inited__|<acct>` 在 `data/seen` 里，被清过就会重推 |
| 服务器登不上阿里妈妈 | 机房 IP 风控。**不要试图在服务器上登录**，回本机登录导 Cookie |
| 多个账号串号 | 每个账号不同 UA/语言/平台指纹 + 独立 Chrome profile，别合并 |

## 需求原始语境（给接手的 agent 理解边界）

老板的原话要求：「只有新增了线索才把新增的线索发出来」「不要发送历史的线索到群里哦，千万不要」「再加个手机号所属地」。
**这几条是业务底线，不是技术偏好。** 一旦把历史线索刷进群，等于把一批已经跟进过的客户重新派一遍，会乱套。
