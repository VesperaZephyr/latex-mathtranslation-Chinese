# Étale 上同调讲义 / Lectures on Étale Cohomology

[PDF](milne-etale-cohomology-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | Étale 上同调讲义 / Lectures on Étale Cohomology |
| 作者或编者 | J. S. Milne |
| 出版社或来源 | 作者发布的课程讲义 |
| 版次与年份 | v2.21，2013 年 3 月 22 日 |
| 丛书或卷次 | 未列丛书 |
| ISBN | 不适用（非单行本） |
| 印次 | 不适用 |

从 étale 态射和覆盖解释为什么需要新的拓扑，再构造层上同调。比较定理、基变换和迹公式把几何不变量与有限域上的点数联系起来。

J. S. Milne · 中文译本 · 226 页

[阅读 PDF](milne-etale-cohomology-cn.pdf) · [LaTeX 入口](main.tex) · [返回总目录](../README.md)

前 25 节介绍基本理论，第 26 至 34 节讨论 Weil 猜想的证明。

## 编译

使用完整的 TeX Live，在本目录运行以下命令。

~~~sh
xelatex main.tex
makeindex main.idx
xelatex main.tex
xelatex main.tex
~~~

编译输出为 main.pdf，仓库中的成品按书名命名。
