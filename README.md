# SCUT BDMA Wiki

> 华南理工大学 · 大数据管理与应用专业 · 个人课程复习 wiki

[![Deploy Wiki](https://github.com/trilliverse/scut-bdma-wiki/actions/workflows/deploy.yml/badge.svg)](https://github.com/trilliverse/scut-bdma-wiki/actions/workflows/deploy.yml)

线上地址：<https://trilliverse.github.io/scut-bdma-wiki/>

> **部署需手动触发**：push 到 main 不会自动部署。准备发布时去仓库 → Actions → "Deploy Wiki" → 右上 "Run workflow"。

## 本地开发

```bash
# 一次性：装 uv（若未安装）
curl -LsSf https://astral.sh/uv/install.sh | sh

# 同步依赖
uv sync

# 启动本地预览（默认 http://localhost:9876/scut-bdma-wiki/）
./run.sh
# 自定义端口：./run.sh 9999

# 严格构建检查
uv run mkdocs build --strict
```

## 技术栈

- [MkDocs](https://www.mkdocs.org/) + [Material for MkDocs](https://squidfunk.github.io/mkdocs-material/)
- [uv](https://docs.astral.sh/uv/) 管理 Python 环境与依赖
- GitHub Actions + GitHub Pages（`deploy-pages@v4`）
- MathJax 3 用于公式渲染

设计灵感来自 [OI-wiki](https://oi-wiki.org/) 与 [SCUT-BDA Wiki](https://scut-bda.github.io/BDA-wiki/)。

## License

笔记原创内容采用 [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)。
