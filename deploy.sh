#!/usr/bin/env bash
# 把 ../实验笔记.html 同步到本目录的 index.html，并推送到 GitHub Pages 仓库。
# 用法：在 Git Bash 中运行  bash deploy.sh
set -euo pipefail
cd "$(dirname "$0")"

SRC="../实验笔记.html"
if [ ! -f "$SRC" ]; then
  echo "找不到源文件：$SRC" >&2
  exit 1
fi

cp "$SRC" index.html

if git diff --quiet -- index.html && git diff --cached --quiet -- index.html; then
  echo "index.html 没有变化；如需强制触发重新部署，可先修改 README.md 后再运行。"
fi

git add index.html
if ! git diff --cached --quiet; then
  git commit -m "更新实验笔记 $(date '+%Y-%m-%d %H:%M')"
  git push origin main
  echo "已推送。约 1 分钟后生效：https://cxrboncxygen.github.io/a100-experiment-notes/"
else
  echo "没有需要提交的更新。"
fi
