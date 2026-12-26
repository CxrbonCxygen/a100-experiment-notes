#!/usr/bin/env bash
# 把 ../实验笔记.html 同步为 index.html，把 ../按数据集汇总.html 同步为 by-dataset.html，并推送到 GitHub Pages 仓库。
# 用法：在 Git Bash 中运行  bash deploy.sh
set -euo pipefail
cd "$(dirname "$0")"

SRC="../实验笔记.html"
if [ ! -f "$SRC" ]; then
  echo "找不到源文件：$SRC" >&2
  exit 1
fi
cp "$SRC" index.html

SRC_DATASETS="../按数据集汇总.html"
if [ -f "$SRC_DATASETS" ]; then
  cp "$SRC_DATASETS" by-dataset.html
else
  echo "未找到 $SRC_DATASETS；保留仓库中已有的 by-dataset.html。" >&2
fi

git add index.html by-dataset.html
if git diff --cached --quiet; then
  echo "页面没有变化；如需强制触发重新部署，可先修改 README.md 后再运行。"
else
  git commit -m "更新实验笔记 $(date '+%Y-%m-%d %H:%M')"
  git push origin main
  echo "已推送。约 1 分钟后生效：https://cxrboncxygen.github.io/a100-experiment-notes/"
  echo "按数据集汇总：https://cxrboncxygen.github.io/a100-experiment-notes/by-dataset.html"
fi
