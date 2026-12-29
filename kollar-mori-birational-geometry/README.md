# 代数簇的双有理几何 / Birational Geometry of Algebraic Varieties

本项目是 János Kollár 与 Shigefumi Mori（合作者 C. H. Clemens、A. Corti）所著 *Birational Geometry of Algebraic Varieties*（Cambridge Tracts in Mathematics 134, Cambridge University Press, 1998; 2008 数字重印版）的中文 LaTeX 翻译源码。

## 书目信息

| 项目 | 信息 |
|---|---|
| 中文书名 | 代数簇的双有理几何 |
| 原书书名 | Birational Geometry of Algebraic Varieties |
| 作者 | János Kollár、Shigefumi Mori（合作者：C. H. Clemens、A. Corti） |
| 出版社 | Cambridge University Press |
| 丛书 | Cambridge Tracts in Mathematics 134 |
| 版本 | 1998 年初版，2008 年数字重印版 |
| ISBN | 978-0-521-63277-5（精装）、978-0-521-06022-6（平装） |
| 书目链接 | <https://www.cambridge.org/9780521632775> |

## 翻译与排版特色

- **仿原书版式模板（`kollarmori.cls`）**：采用原书 6 × 9 in 开本、CUP CTM 134 蔚蓝色（`#569FD4`）矢量封面、页眉书名/章标题样式，以及原书独特的双计数器编号体系（节号 `1.1` 与编号环境 `1.2`、独立公式号 `(1.1)`）。
- **独立译注体系**：通过 `manyfoot` 将全书 101 条译注置于页脚独立层（编号 `[译1]`、`[译2]`…），与原书作者脚注（`†`）明确区分。
- **全书超链接与索引**：覆盖全书引言及第 1–7 章、154 条原语种参考文献与双栏术语索引，所有目录、交叉引用、文献引用与索引页码均支持超链接跳转。
- **术语与规范**：统一术语表见 [glossary.md](glossary.md)，排版样式说明见 [style-spec.md](style-spec.md)。

## 目录结构

```text
.
├── main.tex                   # 主控文件
├── kollarmori.cls             # 仿原书 CUP CTM 134 版式文档类
├── kollarmori.ist             # MakeIndex 索引样式文件
├── frontmatter/
│   ├── title.tex              # 封面、半扉页、扉页与版权页
│   └── preface.tex            # 原书前言与译者说明
├── chapters/
│   ├── ch00-intro.tex         # 引言（0.1–0.4）
│   ├── ch01.tex               # 第 1 章：极小模型纲领导引
│   ├── ch02.tex               # 第 2 章：奇点与对数典范奇点
│   ├── ch03.tex               # 第 3 章：锥定理与收缩定理
│   ├── ch04.tex               # 第 4 章：曲面与三维簇的奇点
│   ├── ch05.tex               # 第 5 章：奇点、消失定理与局部性质
│   ├── ch06.tex               # 第 6 章：翻转的存在性
│   └── ch07.tex               # 第 7 章：翻转的终止性与三维极小模型
├── backmatter/
│   └── bibliography.tex       # 参考文献（154 条）
├── glossary.md                # 术语对照表
├── style-spec.md              # 模板与排版规范
└── README.md                  # 本说明文件
```

## 本地编译

需要安装完整版 TeX Live（含 `XeLaTeX`、`xeCJK`、`manyfoot`、`tikz`、`Fandol` 中文字体及 `TeX Gyre Termes`）。在项目根目录依次运行：

```sh
xelatex main.tex
xelatex main.tex
makeindex -s kollarmori.ist main.idx
xelatex main.tex
xelatex main.tex
```

编译完成后生成 `main.pdf`。

## 版权说明

本中文译本仅供个人学习与学术交流使用，原著版权归 Cambridge University Press 及原作者所有，请支持正版图书。
