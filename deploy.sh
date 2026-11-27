#!/bin/zsh
# 把最新的计划表推到 GitHub Pages（github.com 需直连，沙箱代理会 502）
set -e
SRC="/Users/zhuwj/WorkBuddy/2026-11-27-10-37-15/ds-35day-plan.html"
cp "$SRC" "$(dirname "$0")/index.html"
cd "$(dirname "$0")"
git add -A
git commit -m "更新计划表 $(date '+%Y-%m-%d %H:%M')" || echo "无变更"
env -u http_proxy -u https_proxy -u ALL_PROXY -u HTTP_PROXY -u HTTPS_PROXY \
  git push origin main
echo "已推送，约 30 秒后生效：https://adolphus0alien.github.io/ds-35day-plan/"
