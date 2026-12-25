# 泛函分析、Sobolev 空间与偏微分方程 / Functional Analysis, Sobolev Spaces and Partial Differential Equations

[PDF](brezis-functional-analysis-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | 泛函分析、Sobolev 空间与偏微分方程 / Functional Analysis, Sobolev Spaces and Partial Differential Equations |
| 作者或编者 | Haim Brezis |
| 出版社或来源 | Springer |
| 版次与年份 | 2011 年版 |
| 丛书或卷次 | Universitext |
| ISBN | 978-0-387-70913-0 |
| 印次 | 未注明 |

从凸集分离、弱收敛和对偶理论走向 Sobolev 空间。通过边值问题的弱形式，说明泛函分析中的存在性和紧性定理怎样用于偏微分方程。

**原作者：Haim Brezis**

本书从泛函分析基础出发，介绍 Banach 与 Hilbert 空间、Sobolev 空间及椭圆型、演化型偏微分方程的变分方法。本目录提供该书中文译稿的 LaTeX 源码，供读者学习、编译和校订。

## 制作与审校

本项目使用 `mathtranslation` 技能进行数学翻译审阅与校对。排版采用基于李文威《代数学方法》的 `AJbook.cls` 模板，使用 XeLaTeX、texindy 处理排版、参考文献和索引。译文及相关修订以原书为核对依据；发现问题欢迎提出。

## 编译

需要 TeX Live（含 XeLaTeX、中文字体与相关宏包）、texindy。在本目录运行：

```sh
xelatex -interaction=nonstopmode main.tex
texindy -M texindy -I xelatex -C utf8 main.idx
xelatex -interaction=nonstopmode main.tex
xelatex -interaction=nonstopmode main.tex
```

若索引页码在再次排版后变化，应重新生成索引并运行 XeLaTeX，直至页码稳定。`chapters/` 为正文，`figures/` 为正文引用的插图；审阅缓存、OCR 中间结果和编译产物不属于本次更新。

## 反馈与许可

请通过仓库 Issue 或 Pull Request 指出问题。原书的著作权属于相应权利人；本目录已有的许可文件见 [LICENSE](LICENSE)。
