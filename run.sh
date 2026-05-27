#!/usr/bin/env bash
# 本地预览 wiki。默认端口 9876（避开 vLLM 常用的 8000/8001、Gradio 7860、Jupyter 8888 等）。
# 用法：
#   ./run.sh           # 端口 9876
#   ./run.sh 9999      # 自定义端口
set -e

# 关掉 mkdocs-material 启动时打印的 MkDocs 2.0 倡议横幅（与功能无关，仅为社区议题广告）
export NO_MKDOCS_2_WARNING=true

PORT="${1:-9876}"
uv run mkdocs serve -a "0.0.0.0:${PORT}"
