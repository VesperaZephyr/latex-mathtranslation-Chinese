# 相交理论（第 2 版）

William Fulton · 中文译本 · 428 页

[阅读 PDF](fulton-intersection-theory-cn.pdf) · [LaTeX 入口](main.tex) · [返回总目录](../README.md)

采用 MathTranslations 版式。全书含 20 章、两个附录、符号表及索引。

## 编译

使用完整的 TeX Live，在本目录运行以下命令。

~~~sh
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
~~~

编译输出为 main.pdf，仓库中的成品按书名命名。
