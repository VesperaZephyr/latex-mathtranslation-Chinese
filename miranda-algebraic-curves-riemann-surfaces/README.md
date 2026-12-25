# 代数曲线与 Riemann 面 / Algebraic Curves and Riemann Surfaces

[PDF](miranda-algebraic-curves-riemann-surfaces-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | 代数曲线与 Riemann 面 / Algebraic Curves and Riemann Surfaces |
| 作者或编者 | Rick Miranda |
| 出版社或来源 | American Mathematical Society |
| 版次与年份 | 1995 年版 |
| 丛书或卷次 | Graduate Studies in Mathematics (GSM) 5 |
| ISBN | 0-8218-0268-2 |
| 印次 | 未注明 |

把复代数曲线与紧 Riemann 面放在一起研究。通过分歧覆盖、因子和亚纯微分，解释亏格怎样限制曲面上的函数与映射。

原作者：Rick Miranda。《代数曲线与黎曼曲面》中文译稿。

## 源码结构

从 [main.tex](main.tex) 进入。正文位于 chapters/，符号索引见 notation-index.tex，书目见 references.bib。

## 编译

在本目录使用 TeX Live 的 XeLaTeX 和 Biber。

```sh
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

生成文件为 main.pdf。
