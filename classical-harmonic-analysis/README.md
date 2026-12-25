# 古典调和分析 / 古典調和解析

[PDF](classical-harmonic-analysis-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | 古典调和分析 / 古典調和解析 |
| 作者或编者 | 藪田公三、中路貴彦、佐藤圓治、田中仁、宮地晶彦 |
| 出版社或来源 | 朝倉書店 |
| 版次与年份 | 2008 年初版 |
| 丛书或卷次 | 解析学百科 I |
| ISBN | 978-4-254-11726-4 |
| 印次 | 2008 年第 1 印 |

由 Fourier 级数与 Fourier 积分的收敛问题引出极大函数、奇异积分和函数空间，展示点态收敛与范数估计之间的联系。

薮田公三等 · 中文译本 · 365 页

[阅读 PDF](classical-harmonic-analysis-cn.pdf) · [LaTeX 入口](main.tex) · [返回总目录](../README.md)

正文按章、节拆分，各章参考文献单独排印。

## 编译

使用完整的 TeX Live，在本目录运行以下命令。

~~~sh
xelatex main.tex
makeindex main.idx
xelatex main.tex
xelatex main.tex
~~~

编译输出为 main.pdf，仓库中的成品按书名命名。
