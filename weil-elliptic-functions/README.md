# 按 Eisenstein 与 Kronecker 观点的椭圆函数 / Elliptic Functions according to Eisenstein and Kronecker

[PDF](weil-elliptic-functions-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | 按 Eisenstein 与 Kronecker 观点的椭圆函数 / Elliptic Functions according to Eisenstein and Kronecker |
| 作者或编者 | André Weil |
| 出版社或来源 | Springer-Verlag |
| 版次与年份 | 1976 年版 |
| 丛书或卷次 | Ergebnisse der Mathematik und ihrer Grenzgebiete 88 |
| ISBN | 3-540-07422-8 |
| 印次 | 未注明 |

从格点求和重新构造椭圆函数，细究条件收敛时求和顺序的作用。借 Eisenstein 级数和 Kronecker 的公式联系复分析与数论。

**原作者：André Weil**

*中文翻译稿* — Chinese translation / LaTeX typeset

本目录是 **latex-mathtranslation-Chinese（数学著作中文翻译合集）** 的一个子项目。

---

## 项目简介 / Project Introduction

本目录是 **latex-mathtranslation-Chinese（数学著作中文翻译合集）** 中的一本：《按 Eisenstein 与 Kronecker 观点的椭圆函数》（*Elliptic Functions according to Eisenstein and Kronecker*） 的中文翻译（LaTeX 排版）。译文在尽力贴合原意的前提下以中文呈现，便于中文读者研读。

This directory is part of the **latex-mathtranslation-Chinese (Chinese translations collection)**: a Chinese translation (typeset in LaTeX) of *Elliptic Functions according to Eisenstein and Kronecker*. The translation renders the original into Chinese while striving to stay faithful to its meaning, for the benefit of Chinese readers.

---

## 项目特点 / Project Features

- **中文译稿**：两部分（Eisenstein 与 Kronecker）九章全部译出，含记号表与术语索引
- **忠实原书体例**：章号用罗马数字，原书内无标题的 §1.、§2. 节号以 @@\weilsec@@ 还原并保留页眉标记
- **Weil 记号宏**：原书数学记号（@@\esum@@、@@\ee@@、@@\RR@@、@@\CC@@ 等）在主文件中定义
- **开源**：所有 LaTeX 源以 CC BY-NC-SA 4.0 国际许可证托管

- **中文译稿**: 两部分（Eisenstein 与 Kronecker）九章全部译出，含记号表与术语索引
- **忠实原书体例**: 章号用罗马数字，原书内无标题的 §1.、§2. 节号以 @@\weilsec@@ 还原并保留页眉标记
- **Weil 记号宏**: 原书数学记号（@@\esum@@、@@\ee@@、@@\RR@@、@@\CC@@ 等）在主文件中定义
- **开源**: 所有 LaTeX 源以 CC BY-NC-SA 4.0 国际许可证托管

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
weil-elliptic-functions/
├── main.tex            # 主控文件（记号宏与编号适配）
├── mathtranslation.cls # 基类（不改）
├── preface.tex         # 译者前言
├── chapters/           # ch01–ch09、notations.tex
├── references.bib      # 书目数据
├── glossary.md         # 术语表
└── graphics/logo.pdf   # 封面 logo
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

- 由衷感谢《《按 Eisenstein 与 Kronecker 观点的椭圆函数》（*Elliptic Functions according to Eisenstein and Kronecker*）》的原作者 **André Weil** 写下这部著作。
- 感谢所有为本子项目贡献力量与建议的数学爱好者。

- Sincere thanks to **André Weil** for writing **Elliptic Functions according to Eisenstein and Kronecker**.
- Thanks to all mathematics enthusiasts who contributed to this sub-project.
