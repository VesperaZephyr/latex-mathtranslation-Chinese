# 数学史概略（1700–1900） / Abrégé d’histoire des mathématiques 1700–1900

[PDF](dieudonne-abrege-histoire-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | 数学史概略（1700–1900） / Abrégé d’histoire des mathématiques 1700–1900 |
| 作者或编者 | Jean Dieudonné 主编，多人合著 |
| 出版社或来源 | Hermann |
| 版次与年份 | 1978 年版 |
| 丛书或卷次 | 未列丛书 |
| ISBN | 2-7056-6024-0 |
| 印次 | 未注明 |

按数学分支追踪十八、十九世纪的概念演变。从分析的严格化到代数结构的形成，各篇说明具体问题怎样改变数学家使用的语言和证明方法。

**原作者：Jean Dieudonné 等**

*中文翻译稿* — Chinese translation / LaTeX typeset

本目录是 **latex-mathtranslation-Chinese（数学著作中文翻译合集）** 的一个子项目。

---

## 项目简介 / Project Introduction

本目录是 **latex-mathtranslation-Chinese（数学著作中文翻译合集）** 中的一本：《数学史概略 1700–1900》（*Abrégé d'histoire des mathématiques 1700–1900*） 的中文翻译（LaTeX 排版）。译文在尽力贴合原意的前提下以中文呈现，便于中文读者研读。

This directory is part of the **latex-mathtranslation-Chinese (Chinese translations collection)**: a Chinese translation (typeset in LaTeX) of *Abrégé d'histoire des mathématiques 1700–1900*. The translation renders the original into Chinese while striving to stay faithful to its meaning, for the benefit of Chinese readers.

---

## 项目特点 / Project Features

- **中文译稿**：十二章全部译出，各章由不同数学家分起撰写
- **Hermann 原书版式**：封面、扉页、目录与章首样式由 @@hermannbook.cls@@ 复刻
- **原生 TikZ 图**：原书插图以 TikZ 重绘，无外部图片依赖
- **双索引**：卷末附「历史索引」与「术语索引」，文献引用可点击

- **中文译稿**: 十二章全部译出，各章由不同数学家分起撰写
- **Hermann 原书版式**: 封面、扉页、目录与章首样式由 @@hermannbook.cls@@ 复刻
- **原生 TikZ 图**: 原书插图以 TikZ 重绘，无外部图片依赖
- **双索引**: 卷末附「历史索引」与「术语索引」，文献引用可点击

---

## 仓库源码入口 / Source entry points

- [主控文件 @@main.tex@@](main.tex)

编译前请进入所选入口所在目录；下方命令是一般示例，参考文献、索引和字体步骤以该项目源码及实际环境为准。本次 README 整理核对了仓库路径，未重新验证每个项目的完整构建。

## 编译方法 / Compilation Instructions

本项目使用 XeLaTeX 编译器。建议通过 `latexmk` 自动完成多轮编译：

This project uses the XeLaTeX compiler. We recommend `latexmk` for multiple passes:

```bash
# 基础编译 / basic
xelatex main.tex

# 若使用 biblatex/biber:
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex

# 一键编译 / one-shot
latexmk -xelatex main.tex
```

### 编译环境要求 / Environment Requirements

- TeX Live 2023 或更高版本 / TeX Live 2023 or later
- 已安装 ctex 宏包（中文支持）/ ctex package installed (Chinese support)
- 已安装 amsmath、amssymb、graphicx 等常用数学与图形宏包

---

## 项目结构 / Project Structure

```
dieudonne-abrege-histoire/
├── main.tex             # 主控文件
├── hermannbook.cls      # Hermann 版式模板
├── front/avantpropos.tex # 译者前言
├── chapters/            # 各章正文（ch00_intro–ch11）
├── back/                # histindex.tex（历史索引）、termindex.tex（术语索引）
└── GLOSSARY.md          # 术语与人名表
```

> 说明：上表为源码概要；被 `\includegraphics` 实际引用的插图（如 `figs/`、`figures/`）一并纳入，构建产物（`*.pdf`、`*.aux` 等）不随仓库分发。

---

## 贡献指南 / Contributing

我们非常欢迎任何形式的贡献！若在阅读中发现排版错误、印刷错误、内容疏漏或可改进之处，请通过以下方式参与：

We warmly welcome contributions of any kind! If you find typesetting errors, typos, omissions or improvements, please contribute via:

1. 提交 GitHub Issue 详细描述问题 / Submit a GitHub Issue describing the problem
2. Fork 本仓库，修改后提交 Pull Request / Fork and submit a Pull Request
3. 发送邮件至 vesperazephyr2006@gmail.com

---

## 许可证 | License

本作品采用 **CC BY-NC-SA 4.0 国际许可证** 授权。

This work is licensed under the **CC BY-NC-SA 4.0 International License**.

[![CC BY-NC-SA 4.0](https://licensebuttons.net/l/by-nc-sa/4.0/88x31.png)](https://creativecommons.org/licenses/by-nc-sa/4.0/)

您可以自由地：**分享**（复制、发行本作品）与 **改编**（二次创作），但须遵守：

You are free to **Share** (copy and redistribute) and **Adapt** (remix, transform), subject to:

- **署名 (Attribution)**：给出适当署名，提供许可证链接，并标明是否改动
- **非商业性 (NonCommercial)**：不得将本作品用于商业目的
- **相同方式共享 (ShareAlike)**：二次创作须采用相同许可证分发

完整许可证文本见本目录 `LICENSE` 文件。

Full license text: see the `LICENSE` file in this directory.

> 如果您愿意支持本项目持续制作更多高质量数学教材的重排与中文翻译，请参见仓库顶层 README 的 **「支持作者 / Support the Authors」** 一节：`../README.md#支持作者--support-the-authors`。

---

## 致谢 / Acknowledgments

- 由衷感谢《《数学史概略 1700–1900》（*Abrégé d'histoire des mathématiques 1700–1900*）》的原作者 **Jean Dieudonné 等** 写下这部著作。
- 感谢所有为本子项目贡献力量与建议的数学爱好者。

- Sincere thanks to **Jean Dieudonné 等** for writing **Abrégé d'histoire des mathématiques 1700–1900**.
- Thanks to all mathematics enthusiasts who contributed to this sub-project.
