# Algebraic Curves and Riemann Surfaces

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
