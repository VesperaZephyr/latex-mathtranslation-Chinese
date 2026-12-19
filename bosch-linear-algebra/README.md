# 线性代数

Siegfried Bosch · 中文译本 · 356 页

[阅读 PDF](bosch-linear-algebra-cn.pdf) · [LaTeX 入口](build_main.tex) · [返回总目录](../README.md)

正文见 chapters，原书图件见 figures_book_crop。索引兼作德汉术语对照。

## 编译

使用完整的 TeX Live，在本目录运行以下命令。

~~~sh
xelatex build_main.tex
texindy -M texindy -I xelatex -C utf8 build_main.idx
xelatex build_main.tex
xelatex build_main.tex
~~~

编译输出为 build_main.pdf，仓库中的成品按书名命名。
