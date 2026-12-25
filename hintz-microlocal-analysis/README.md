# 微局部分析导论 / An Introduction to Microlocal Analysis

[PDF](hintz-microlocal-analysis-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | 微局部分析导论 / An Introduction to Microlocal Analysis |
| 作者或编者 | Peter Hintz |
| 出版社或来源 | Springer |
| 版次与年份 | 2025 年版 |
| 丛书或卷次 | Graduate Texts in Mathematics (GTM) 304 |
| ISBN | 978-3-031-90705-0 |
| 印次 | 未注明 |

波前集同时记录分布在哪一点、沿哪个频率方向失去光滑性。书中利用伪微分算子将正则性问题局部化，进而研究奇性沿特征流的传播。

**原作者：Peter Hintz**

本书介绍微局部分析的基本工具及其在偏微分方程中的应用，涉及分布、Fourier 分析、伪微分算子和奇性传播。本目录提供该书中文译稿的 LaTeX 源码，供读者学习、编译和校订。

## 制作与审校

本项目的审校记录采用 `mathtranslation` 技能及其图形、术语等专项流程。排版采用基于李文威《代数学方法》的 `AJbook.cls` 模板，使用 XeLaTeX、texindy、Biber 和 splitindex 处理排版、参考文献和索引。译文及相关修订以原书为核对依据；发现问题欢迎提出。

## 编译

需要 TeX Live（含 XeLaTeX、中文字体与相关宏包）、texindy、Biber 和 splitindex。在本目录运行：

```sh
xelatex -interaction=nonstopmode main.tex
biber main
splitindex -m "" main.idx
texindy -M texindy -I xelatex -C utf8 -o main-main.ind main-main.idx
xelatex -interaction=nonstopmode main.tex
xelatex -interaction=nonstopmode main.tex
```

若索引页码在再次排版后变化，应重新生成索引并运行 XeLaTeX，直至页码稳定。`chapters/` 为正文，`figs/` 为正文引用的插图；审阅缓存、OCR 中间结果和编译产物不属于本次更新。

## 反馈与许可

请通过仓库 Issue 或 Pull Request 指出问题。原书的著作权属于相应权利人；本目录已有的许可文件见 [LICENSE](LICENSE)。
