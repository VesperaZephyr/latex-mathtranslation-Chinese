# Riemann Surfaces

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
