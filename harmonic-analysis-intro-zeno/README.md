# 调和分析入门——为深入理解函数的性质 / 調和解析への招待：関数の性質を深く理解するために

[PDF](harmonic-analysis-intro-zeno-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | 调和分析入门——为深入理解函数的性质 / 調和解析への招待：関数の性質を深く理解するために |
| 作者或编者 | 澤野嘉宏 |
| 出版社或来源 | サイエンス社 |
| 版次与年份 | 2022 年版 |
| 丛书或卷次 | SGC ライブラリ 174 |
| ISBN | 978-4-7819-1538-8 |
| 印次 | 未注明 |

用局部平均和极大函数刻画函数的大小与振荡。通过范数不等式和练习，逐步引入 Fourier 分析与函数空间中的常用估计。

**原作者：澤野嘉宏**

*中文翻译稿* — Chinese translation / LaTeX typeset

本目录是 **latex-mathtranslation-Chinese（数学著作中文翻译合集）** 的一个子项目。

---

## 项目简介 / Project Introduction

本目录是 **latex-mathtranslation-Chinese（数学著作中文翻译合集）** 中的一本：数学著作《调和分析入门——为深入理解函数的性质》的中文翻译（LaTeX 排版）。译文在尽力贴合原意的前提下以中文呈现，便于中文读者研读。

This directory is part of the **latex-mathtranslation-Chinese (Chinese translations collection)**: a Chinese translation (typeset in LaTeX) of *调和分析入门——为深入理解函数的性质*. The translation renders the original into Chinese while striving to stay faithful to its meaning, for the benefit of Chinese readers.

---

## 项目特点 / Project Features

- **中文译稿**：在尽力贴合原意的前提下以中文呈现，便于中文读者研读
- **专业 LaTeX 排版**：数学公式与原文一致，字体清晰锐利
- **优化的阅读体验**：行距与页边距经仔细调整，适合屏幕阅读与打印
- **完整的超链接支持**：目录、引用、定理编号、索引页码均为可点击链接
- **开源**：所有 LaTeX 源以 CC BY-NC-SA 4.0 国际许可证托管，可自由获取与改进

- **Faithful to the source**: the content follows the original and is rendered into Chinese while staying close to its meaning
- **Professional LaTeX typesetting**: crisp and sharp mathematical formulas with modern fonts
- **Optimized reading experience**: carefully adjusted line spacing and margins for screen and print
- **Full hyperlink support**: table of contents, citations, theorem numbers and index page numbers are clickable
- **Open source**: all LaTeX source is hosted under the CC BY-NC-SA 4.0 International License

---

## 仓库源码入口 / Source entry points

- [`main.tex`](main.tex)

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
harmonic-analysis-intro-zeno/
├── AJbook.cls
├── c1s1.tex
├── c1s10.tex
├── c1s11.tex
├── c1s2.tex
├── c1s3.tex
├── c1s4.tex
├── c1s5.tex
├── c1s6.tex
├── c1s7.tex
├── c1s8.tex
├── c1s9.tex
├── c2s1.tex
├── c2s2.tex
├── c2s3.tex
├── c2s4.tex
├── c2s5.tex
├── c3s1.tex
├── c3s2.tex
├── c3s3.tex
├── c4s1.tex
├── c4s2.tex
├── c4s3.tex
├── c4s4.tex
├── c4s5.tex
├── c4s6.tex
├── c5s1.tex
├── c5s2.tex
├── c5s3.tex
├── c5s4.tex
├── c5s5.tex
├── c5s6.tex
├── c6s1.tex
├── c6s2.tex
├── chapter01.tex
├── chapter02.tex
├── chapter03.tex
├── chapter04.tex
├── chapter05.tex
├── chapter06.tex
├── cover.tex
├── coverpage.tex
├── font-setup-open.tex
├── main.tex
├── myarrows.sty
├── mycommand.sty
├── preface.tex
├── refs.tex
├── solutions.tex
├── test_ch1.tex
├── test_ch2.tex
├── test_ch3.tex
├── test_ch4.tex
├── test_ch5.tex
├── test_ch6.tex
├── test_refs.tex
├── test_solutions.tex
└── titles-setup.tex
```

> 说明：上表为源码概要；被 `\includegraphics` 实际引用的插图（如 `figs/`、`figures/`）一并纳入，构建产物（`*.pdf`、`*.aux` 等）不随仓库分发。

## 审阅修订 / Reviewed revision (2026-12-02)

本目录源码与 PDF 已合入 2026-12-02 定稿 T14,完成原书 168 个实页、4300 个审阅单元的双向复核。依据泽野嘉宏《調和解析への招待》2022 年初版及一刷勘误,主要工作包括: 补译第 1、4 章章首导言与版权页; 补回解答 5.4、5.5 的漏式与定理 4.5 的 q 次方; 恢复例 1.13 的竖网格; 落实一刷勘误(定理 1.5(1) 的 K^q 缩放项、定理 1.10 鞅变换的正号等)。

- 最终 PDF: [`harmonic-analysis-intro-zeno-cn.pdf`](harmonic-analysis-intro-zeno-cn.pdf),146 页,SHA-256 `f10558cbaf8dd004b666f73984133bf4d7cbbac3234f8a75e65b54bb73ab5bc9` 对应初稿快照; 定稿见 `审阅证据/逐句逐式/T14-终稿验收.md`。
- 构建顺序: XeLaTeX -> Biber -> XeLaTeX -> texindy -> XeLaTeX; 编译错误、未定义引用、缺字与 overfull 均为 0。
- 审校报告: [`审阅记录.txt`](审阅记录.txt); 分章审阅证据见 `审阅证据/`(逐句逐式的 PNG 裁片未入库)。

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

- 由衷感谢《调和分析入门——为深入理解函数的性质》的原作者 **澤野嘉宏** 写下这部著作。
- 感谢所有为本子项目贡献力量与建议的数学爱好者。

- Sincere thanks to **澤野嘉宏** for writing *调和分析入门——为深入理解函数的性质*.
- Thanks to all mathematics enthusiasts who contributed to this sub-project.
