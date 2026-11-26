#!/usr/bin/env bash
#
# CNB git 包装器
#
# 背景：CNB 的 git 服务只接受 Authorization: Bearer 认证。标准 git 走 Basic
#       认证会被当作匿名请求，私有仓库一律返回 "Repository Not Found"。
#       注意：报的不是 403，是 404，极易误判成「仓库不存在」。
#
# 用法：
#   ./scripts/cnb-git.sh push
#   ./scripts/cnb-git.sh fetch
#   ./scripts/cnb-git.sh clone <url>
#
set -u

TOKEN_FILE="${HOME}/.cnb/token"

# 顺带触发一次令牌续期：token 过期时 cnb status 会用 refresh_token 自动换新
if command -v cnb >/dev/null 2>&1; then
  cnb status >/dev/null 2>&1 || true
fi

if [ ! -f "${TOKEN_FILE}" ]; then
  echo "错误：找不到 ${TOKEN_FILE}，请先执行 cnb login" >&2
  exit 1
fi

TOKEN=$(sed -n 's/.*"access_token"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "${TOKEN_FILE}" | head -1)

if [ -z "${TOKEN}" ]; then
  echo "错误：无法解析 access_token，请重新执行 cnb login" >&2
  exit 1
fi

exec git -c http.extraHeader="Authorization: Bearer ${TOKEN}" "$@"
