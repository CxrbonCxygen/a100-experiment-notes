# LLaDA-8B-Instruct · A100 实验笔记

在线页面：

- 实验笔记（按任务）：<https://cxrboncxygen.github.io/a100-experiment-notes/>
- 按数据集汇总：<https://cxrboncxygen.github.io/a100-experiment-notes/by-dataset.html>

本仓库用于发布 `实验笔记.html` 与 `按数据集汇总.html` 的网页版本，源文件保存在本地 `A100_结果笔记/`。

## 更新方法

1. 更新本地的 `实验笔记.html` / `按数据集汇总.html`。
2. 在本目录（`github-pages/`）的 Git Bash 中运行：

   ```bash
   bash deploy.sh
   ```

   脚本会把 `../实验笔记.html` 复制为 `index.html`、`../按数据集汇总.html` 复制为 `by-dataset.html`，提交并推送到 `main` 分支。
3. 等待约 1 分钟，刷新对应页面即可。
