# 线性代数 / Lineare Algebra

[PDF](bosch-linear-algebra-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | 线性代数 / Lineare Algebra |
| 作者或编者 | Siegfried Bosch |
| 出版社或来源 | Springer Spektrum |
| 版次与年份 | 2014 年第 5 版，修订增补 |
| 丛书或卷次 | Springer-Lehrbuch |
| ISBN | 978-3-642-55259-5 |
| 印次 | 未注明 |

把矩阵看作线性映射在基下的表示，从换基引出相似与标准形。多项式和行列式的理论为特征值计算及 Euclid、酉空间上的分类提供工具。

## 编译

第六轮修订采用原书版式。安装 TeX Live、Python、PyMuPDF 和 fontTools 后，在本目录运行 `python build.py`。脚本调用 XeLaTeX 和 texindy，生成德汉术语索引与页码链接，并修补 PDF 字体映射。入口为 [build_main.tex](build_main.tex)，输出为 `build_main.pdf`。
