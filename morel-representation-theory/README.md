# 表示论 · MAT 449

Sophie Morel · 中文译本 · 268 页

[阅读 PDF](morel-representation-theory-cn.pdf) · [LaTeX 入口](main.tex) · [返回总目录](../README.md)

正文按部分编排，附录 A、B 和参考文献分别排在正文之后。

## 编译

使用完整的 TeX Live，在本目录运行以下命令。

~~~sh
xelatex main.tex
biber main
makeindex main.idx
xelatex main.tex
xelatex main.tex
~~~

编译输出为 main.pdf，仓库中的成品按书名命名。
