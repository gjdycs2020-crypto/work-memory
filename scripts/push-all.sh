#!/usr/bin/env bash
#
# 一次推送到全部远端：CNB（主）+ GitHub（镜像）
#
# 用法：
#   ./scripts/push-all.sh          # push origin(main) + github(main)
#   ./scripts/push-all.sh fetch    # 两个远端都 fetch
#
# 说明：
#   - CNB 只认 Bearer，必须经 cnb-git.sh
#   - GitHub 走 Windows 凭证管理器里已存的 zhumeng2026 凭证，直接 git 即可
#   - GitHub 失败不阻塞 CNB：先推 CNB，再尝试 GitHub，最后汇报两边结果
#
set -u

cd "$(dirname "$0")/.." || exit 1

ACTION="${1:-push}"

if [ "$ACTION" = "fetch" ]; then
  echo "=== fetch CNB ==="
  ./scripts/cnb-git.sh fetch origin
  echo "=== fetch GitHub ==="
  git fetch github || echo "[警告] GitHub fetch 失败（不影响 CNB）"
  exit 0
fi

echo "=== 1/2 推送 CNB ==="
if ./scripts/cnb-git.sh push origin main; then
  echo "[OK] CNB 已推送"
else
  echo "[失败] CNB 推送失败"
  exit 1
fi

echo "=== 2/2 推送 GitHub ==="
if GIT_TERMINAL_PROMPT=0 timeout 180 git push github main; then
  echo "[OK] GitHub 已推送"
else
  echo "[警告] GitHub 推送失败（CNB 已成功，本地提交不受影响）"
  echo "        排查：凭证管理器里 github.com 的令牌是否过期；过期后重新登录一次即可"
fi
