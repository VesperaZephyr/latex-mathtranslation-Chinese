# 代数：第零章 / Algebra: Chapter 0

[PDF](aluffi-algebra-chapter-0-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | 代数：第零章 / Algebra: Chapter 0 |
| 作者或编者 | Paolo Aluffi |
| 出版社或来源 | American Mathematical Society |
| 版次与年份 | 2009 年版 |
| 丛书或卷次 | Graduate Studies in Mathematics (GSM) 104 |
| ISBN | 978-0-8218-4781-7 |
| 印次 | 未注明 |

以泛性质串联群、环、模和域的构造。直积、商、张量积等例子反复出现，读者由此逐步熟悉范畴与函子的语言，进入同调代数。

**原作者：Paolo Aluffi**

本书以范畴与泛性质为组织线索，讲述群、环、模、线性代数、域与 Galois 理论，并引入同调代数。本目录提供该书中文译稿的 LaTeX 源码，供读者学习、编译和校订。

## 制作与审校

项目整理和审校记录中提及 Codex 与 WorkBuddy。排版采用基于李文威《代数学方法》的 `AJbook.cls` 模板，使用 XeLaTeX、texindy、Biber 和 splitindex 处理排版、参考文献和索引。译文及相关修订以原书为核对依据；发现问题欢迎提出。

## 编译

需要 TeX Live（含 XeLaTeX、中文字体与相关宏包）、texindy、Biber 和 splitindex、Python 3。在本目录运行：

```sh
xelatex -interaction=nonstopmode main.tex
biber main
splitindex -m "" main.idx
python _tools/_fix_idx.py main-sym1.idx main-main.idx
texindy -M texindy -I xelatex -C utf8 -o main-main.ind main-main.idx
texindy -M numeric-sort -M latex -M latex-loc-fmts -M makeindex -I xelatex -C utf8 -o main-sym1.ind main-sym1.idx
xelatex -interaction=nonstopmode main.tex
xelatex -interaction=nonstopmode main.tex
```

若索引页码在再次排版后变化，应重新生成索引并运行 XeLaTeX，直至页码稳定。`chapters/` 为正文，`figs/` 为正文引用的插图，`_tools/_fix_idx.py` 用于索引排序；审阅缓存、OCR 中间结果和编译产物不属于本次更新。

## 反馈与许可

请通过仓库 Issue 或 Pull Request 指出问题。原书的著作权属于相应权利人；本目录已有的许可文件见 [LICENSE](LICENSE)。
