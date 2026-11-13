# Classical Harmonic Analysis（古典调和分析）

**原作者：藪田公三、佐藤圓治、田中仁、宮地晶彦、中路貴彦**

*中文翻译稿* — Chinese translation / LaTeX typeset

本目录是 **latex-mathtranslation-Chinese（数学著作中文翻译合集）** 的一个子项目。

---

## 项目简介 / Project Introduction

本目录是 **latex-mathtranslation-Chinese（数学著作中文翻译合集）** 中的一本：数学著作《Classical Harmonic Analysis》的中文翻译（LaTeX 排版）。译文在尽力贴合原意的前提下以中文呈现，便于中文读者研读。

This directory is part of the **latex-mathtranslation-Chinese (Chinese translations collection)**: a Chinese translation (typeset in LaTeX) of *Classical Harmonic Analysis*. The translation renders the original into Chinese while striving to stay faithful to its meaning, for the benefit of Chinese readers.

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
classical-harmonic-analysis/
├── AJbook.cls
├── Reference.bib
├── c1s1.tex
├── c1s10.tex
├── c1s11.tex
├── c1s12.tex
├── c1s13.tex
├── c1s2.tex
├── c1s3.tex
├── c1s4.tex
├── c1s5.tex
├── c1s6.tex
├── c1s7.tex
├── c1s8.tex
├── c1s9.tex
├── c2s1.tex
├── c2s10.tex
├── c2s11.tex
├── c2s12.tex
├── c2s13.tex
├── c2s14.tex
├── c2s15.tex
├── c2s16.tex
├── c2s17.tex
├── c2s18.tex
├── c2s19.tex
├── c2s2.tex
├── c2s20.tex
├── c2s3.tex
├── c2s4.tex
├── c2s5.tex
├── c2s6.tex
├── c2s7.tex
├── c2s8.tex
├── c2s9.tex
├── c3s1.tex
├── c3s2.tex
├── c3s3.tex
├── c3s4.tex
├── c3s5.tex
├── c4s1.tex
├── c4s2.tex
├── c4s3.tex
├── c4s4.tex
├── c4s5.tex
├── c4s6.tex
├── c4s7.tex
├── c4s8.tex
├── c4s9.tex
├── chapter01.tex
├── chapter02.tex
├── chapter03.tex
├── chapter04.tex
├── cover.tex
├── coverpage.tex
├── font-setup-open.tex
├── main.tex
├── myarrows.sty
├── mycommand.sty
├── preface.tex
├── refs1.tex
├── refs2.tex
├── refs3.tex
├── refs4.tex
├── test_ch1.tex
├── test_ch2.tex
├── test_ch3.tex
├── test_ch4.tex
└── titles-setup.tex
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

- 由衷感谢《Classical Harmonic Analysis》的原作者 **藪田公三、佐藤圓治、田中仁、宮地晶彦、中路貴彦** 写下这部著作。
- 感谢所有为本子项目贡献力量与建议的数学爱好者。

- Sincere thanks to **藪田公三、佐藤圓治、田中仁、宮地晶彦、中路貴彦** for writing *Classical Harmonic Analysis*.
- Thanks to all mathematics enthusiasts who contributed to this sub-project.

