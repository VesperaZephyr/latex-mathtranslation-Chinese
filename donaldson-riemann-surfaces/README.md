# Riemann 面 / Riemann Surfaces

[PDF](donaldson-riemann-surfaces-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | Riemann 面 / Riemann Surfaces |
| 作者或编者 | Simon K. Donaldson |
| 出版社或来源 | Oxford University Press |
| 版次与年份 | 2011 年初版 |
| 丛书或卷次 | Oxford Graduate Texts in Mathematics 22 |
| ISBN | 978-0-19-852639-1 |
| 印次 | 未注明 |

从复坐标和曲面拓扑出发，用调和函数、微分形式和椭圆方程研究 Riemann 面。解析方法贯穿一致化和紧曲面上的函数存在性问题。

原作者：Simon K. Donaldson。《黎曼曲面》中文译稿。

## 源码结构

从 [main.tex](main.tex) 进入。正文位于 chapters/，插图位于 figures/，书目见 references.bib。

## 编译

在本目录使用 TeX Live 的 XeLaTeX 和 Biber。

```sh
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

生成文件为 main.pdf。
