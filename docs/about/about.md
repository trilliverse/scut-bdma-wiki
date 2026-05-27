# 关于本项目

## 项目背景

SCUT BDMA Wiki 起源于本人本科复习阶段对零散笔记的整理需求。原先各门课的复习材料散落在 Markdown 文件、PDF 注释、纸质讲义和云笔记里，每次想回顾时都要重新查找。这个 wiki 把它们集中到一个可搜索、可链接、可持续迭代的站点上。

## 技术选型

| 组件 | 选择 | 备注 |
|------|------|------|
| 静态站点生成器 | [MkDocs](https://www.mkdocs.org/) | 与 OI-wiki、SCUT-BDA Wiki 同栈 |
| 主题 | [Material for MkDocs](https://squidfunk.github.io/mkdocs-material/) | 最新版，不 fork |
| 环境与依赖 | [uv](https://docs.astral.sh/uv/) | `pyproject.toml` + `uv.lock`，与 OI-wiki 一致 |
| 数学渲染 | MathJax 3 | CDN，无构建时渲染 |
| 部署 | GitHub Actions + GitHub Pages | 现代 `deploy-pages@v4` 路径 |

## 目录约定

```
docs/
├── index.md              # 站点首页
├── about/                # 「简介」tab 的内容
│   ├── about.md
│   ├── courses.md        # 27 门课程全局视图
│   └── contribution.md
├── math/                 # 「数学」tab
│   ├── index.md          # 板块总览
│   └── <course-slug>/    # 单门课程
│       ├── index.md      # 课程总览（教材、大纲、复习路径）
│       └── ch01.md ...   # 章节笔记
├── cs/                   # 「计算机科学」tab — 同样结构
├── opt/                  # 「优化决策」tab
├── ds/                   # 「数据科学」tab
├── bigdata/              # 「大数据」tab
├── econ/                 # 「经管」tab
├── assets/               # 图片、logo、PDF 附件
├── stylesheets/          # 站点级 CSS 覆盖
└── javascripts/          # MathJax 配置等
```

**核心约定**：一级 tab 对应学科板块（数学 / 计算机科学 / 优化决策 / 数据科学 / 大数据 / 经管），不按学期分。新增一门课时：在对应板块目录下建 `<course-slug>/`，再到 `mkdocs.yml` 的 `nav:` 对应板块下追加该课程即可。具体板块边界规则见 [课程总览](courses.md) 和 [贡献指南](contribution.md)。

## 许可

笔记原创内容采用 [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) 协议。引用的他人材料（讲义、教材片段、论文）版权归原作者所有，仅作个人学习用途。
