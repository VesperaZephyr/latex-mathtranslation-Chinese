# 表示论 / MAT 449: Representation Theory

[PDF](morel-representation-theory-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | 表示论 / MAT 449: Representation Theory |
| 作者或编者 | Sophie Morel |
| 出版社或来源 | Princeton University（授课机构） |
| 版次与年份 | 2019 年 4 月 26 日讲义 |
| 丛书或卷次 | MAT 449 |
| ISBN | 不适用（非单行本） |
| 印次 | 不适用 |

从群在线性空间上的作用出发，讨论不可约分解、特征标以及诱导与限制。通过这些构造比较群和子群的表示。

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
