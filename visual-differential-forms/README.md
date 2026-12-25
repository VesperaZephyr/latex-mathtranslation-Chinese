# 微分形式与流形上的微积分：可视化导引 / A Visual Introduction to Differential Forms and Calculus on Manifolds

[PDF](visual-differential-forms-cn.pdf) · [返回书目](../README.md)

## 书目信息与内容简介

| 项目 | 书目信息 |
|---|---|
| 书名 | 微分形式与流形上的微积分：可视化导引 / A Visual Introduction to Differential Forms and Calculus on Manifolds |
| 作者或编者 | Jon Pierre Fortney |
| 出版社或来源 | Birkhäuser |
| 版次与年份 | 2018 年版 |
| 丛书或卷次 | 未列丛书 |
| ISBN | 978-3-319-96991-6 |
| 印次 | 未注明 |

从向量、余向量的图像理解微分形式，用楔积、拉回和外微分组织流形上的微积分，最后以 Stokes 定理统一几种经典积分公式。

Jon Pierre Fortney · 中文译本 · 432 页

[阅读 PDF](visual-differential-forms-cn.pdf) · [LaTeX 入口](main.tex) · [返回总目录](../README.md)

12 章与两个附录。附录习题随文排列，书末附术语索引。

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
