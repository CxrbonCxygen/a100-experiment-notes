# LLaDA-8B-Instruct · A100 实验笔记

在线页面：<https://cxrboncxygen.github.io/a100-experiment-notes/>

本仓库只用于发布 `实验笔记.html` 的网页版本，源文件保存在本地 `A100_结果笔记/实验笔记.html`。

## 更新方法

1. 重新生成 `实验笔记.html`。
2. 在本目录（`github-pages/`）的 Git Bash 中运行：

   ```bash
   bash deploy.sh
   ```

   脚本会把 `../实验笔记.html` 复制为 `index.html`，提交并推送到 `main` 分支。
3. 等待约 1 分钟，刷新 <https://cxrboncxygen.github.io/a100-experiment-notes/> 即可。
