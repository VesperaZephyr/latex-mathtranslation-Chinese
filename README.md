# LaTeX 中文翻译合集 / Chinese Translations of Mathematical Texts

本仓库集中存放**数学著作的中文翻译**（LaTeX 排版），与重排仓库
[`latex-remake`](https://github.com/VesperaZephyr/latex-remake) 分离管理：
重排仓库只放「忠于原版版式的 LaTeX 重排源码」，本仓库只放「中文翻译稿」。

This repository collects **Chinese translations** (typeset in LaTeX) of mathematical
works. It is kept separate from the retypeset repository
[`latex-remake`](https://github.com/VesperaZephyr/latex-remake):
that one holds faithful LaTeX retypesets of original texts, while this one holds
Chinese translation manuscripts.

## 收录说明 / What is included

- 仅纳入**可独立编译的必要源码**：`*.tex`、`*.bib`、`*.cls`、`*.sty`、`*.fd`、
  `*.def`、`*.bst`、`*.ist`、`README*`。
- **排除工程 / OCR 文件**（见 `.gitignore`）：`*.png`/`*.jpg`（扫描页）、`*.py`、
  `*.json`（OCR 转储）、`*.txt`、`tools/`、`_ocr_compare/`、`.workbuddy/`、
  以及构建中间产物（`*.aux`/`*.log` 等）。正文实际引用的图片、矢量图和必需的索引处理辅助文件随源码保留。
- **最终编译 PDF 随源码分发**：各项目的中文译本定稿以 `*-cn.pdf`（多册项目按册命名，如 `dat-lectures/01-galois/01-galois-cn.pdf`）置于对应源码目录，方便不编译 LaTeX 的读者直接阅读；其余构建中间产物仍不入库。
- 若某译本确需非 TeX Live 自带的矢量图（`*.pdf`/`*.svg`）或字体文件，单独白名单放行。
- 各项目可能包含自己的 `LICENSE` 文件；请查看对应目录及文末许可说明。

## 书籍目录 / Books

| 书目 / Project | 仓库说明 / README |
|---|---|
| Riemann Surfaces — Simon K. Donaldson，中文译稿 | [阅读项目说明](donaldson-riemann-surfaces/README.md) |
| Algebraic Curves and Riemann Surfaces — Rick Miranda，中文译稿 | [阅读项目说明](miranda-algebraic-curves-riemann-surfaces/README.md) |
| 数学史概略 1700–1900（Abrégé d'histoire des mathématiques，Dieudonné 等），中文译稿 | [你读项目说介位](dieudonne-abrege-histoire/README.md) |
| Lectures on Riemann Surfaces（GTM 81） — Otto Forster，中文译稿 | [阅读项目说明](forster-riemann-surfaces-gtm81/README.md) |
| A Course in Minimal Surfaces（极小曲面教程） | [阅读项目说明](minimal-surfaces/README.md) |
| A Visual Introduction to Differential Forms and Calculus on Manifolds（微分形式与流形上的微积分——可视化导引） | [阅读项目说明](visual-differential-forms/README.md) |
| Algebra: Chapter 0 — 中文译本 | [阅读项目说明](aluffi-algebra-chapter-0/README.md) |
| An Introduction to Microlocal Analysis (GTM 304) — 中文译本 | [阅读项目说明](hintz-microlocal-analysis/README.md) |
| Class Field Theory | [阅读项目说明](milne-class-field-theory/README.md) |
| Classical Harmonic Analysis（古典调和分析） | [阅读项目说明](classical-harmonic-analysis/README.md) |
| Elliptic Curves | [阅读项目说明](milne-elliptic-curves/README.md) |
| Elliptic Functions according to Eisenstein and Kronecker（Weil），中文译稿 | [你读项目说介位](weil-elliptic-functions/README.md) |
| Functional Analysis, Sobolev Spaces and Partial Differential Equations — 中文译本 | [阅读项目说明](brezis-functional-analysis/README.md) |
| Jean-François Dat 数学讲义（七册）中文译本 | [阅读项目说明](dat-lectures/README.md) |
| Lecture Notes in Analysis (2011) | [阅读项目说明](klainerman-lecture-notes-analysis/README.md) |
| Lectures on Bochner-Riesz Means | [阅读项目说明](bochner-riesz-means/README.md) |
| Lectures on Étale Cohomology | [阅读项目说明](milne-etale-cohomology/README.md) |
| Lineare Algebra | [阅读项目说明](bosch-linear-algebra/README.md) |
| MAT 449 Representation Theory | [阅读项目说明](morel-representation-theory/README.md) |
| Étale 代数与 Galois 理论（Grothendieck），中文译稿 | [你读项目说介位](grothendieck-etale-galois/README.md) |
| Oscillatory Integrals in Fourier Analysis（傅里叶分析中的振动积分） | [阅读项目说明](stein-lectures/README.md) |
| Profinite Groups and Galois Cohomology (thesis) | [阅读项目说明](chevalley-profinite-groups/README.md) |
| Représentations p-adiques ordinaires de GL2(Qp) et compatibilité local-global（Breuil–Emerton 讲义） | [阅读项目说明](breuil-emerton/README.md) |
| Stacks and Moduli | [阅读项目说明](stacks-and-moduli/README.md) |
| Suprematism in Harmonic Analysis | [阅读项目说明](cordoba-suprematism-harmonic/README.md) |
| Séminaire de Géométrie Algébrique (SGA) | [阅读项目说明](sga/README.md) |
| Tensor Products (Part I) | [阅读项目说明](tensor-product/README.md) |
| The Geometry of Fractal Sets | [阅读项目说明](fractal-sets-falconer/README.md) |
| 收获与播种（Récoltes et Semailles） | [阅读项目说明](%E6%94%B6%E8%8E%B7%E4%B8%8E%E6%92%AD%E7%A7%8D/%E6%94%B6%E8%8E%B7%E4%B8%8E%E6%92%AD%E7%A7%8D/README.md) |
| 数值线性代数及其应用 (Numerical Linear Algebra and Its Applications) | [阅读项目说明](Numerical%20Linear%20Algebra%20and%20Its%20Applications%20%28Second%20Edition%29/Numerical%20Linear%20Algebra%20and%20Its%20Applications%20%28Second%20Edition%29/README.md) |
| 调和分析入门——为深入理解函数的性质 | [阅读项目说明](harmonic-analysis-intro-zeno/README.md) |

书目链接指向仓库实际的项目说明；多册项目与嵌套目录的源码入口见各自 README。翻译状态和构建条件以各项目记录为准。

## 本地编译 / Building locally

请先查看对应项目 README，进入其所列源码入口所在目录；各书使用的编译器、索引工具和字体可能不同。

## 支持作者 / Support the Authors

本合集是一个完全免费的开源项目，所有翻译工作均由志愿者利用业余时间完成。我们投入大量精力以确保译文质量与内容准确。

This collection is a completely free open-source project. All translation work is done by volunteers in their spare time. We invest significant effort to ensure translation quality and accuracy.

如果这个合集对你的学习与科研有所帮助，欢迎进行小额捐赠，用于购买正版书籍、维护项目与制作更多高质量数学资料：

If this collection helps your study or research, you may consider a small donation. Donations are used to purchase official books, maintain the project, and produce more high-quality mathematical material:

- 购买更多数学经典教材的正版书籍
- 维护项目（仓库托管、域名等）
- 支持更多开源数学项目

- Purchasing official copies of more classic mathematics textbooks
- Maintaining the project (repository hosting, domains, etc.)
- Supporting more open-source mathematics projects

### 捐赠方式 / Donation Methods

| 微信支付 / WeChat Pay | 支付宝 / Alipay |
|----------------------|-----------------|
| ![WeChat](https://github.com/user-attachments/assets/dee2c09a-b5e6-403d-8977-e7fcb99010f7) | ![Alipay](https://github.com/user-attachments/assets/67ed9d86-049f-497c-b44c-7acaefbf3efe) |

## 许可 / License

**许可说明待核实：** 本总说明原声明与部分子项目现有 `LICENSE` 内容不同。请同时查看对应项目的许可文件与原著权利信息；本次 README 整理未改变任何许可文件。

本仓库原总说明声明采用 **Creative Commons Attribution 4.0 International (CC BY 4.0)** 许可证。

The prior repository-wide statement specifies **CC BY 4.0**; some subdirectories contain different license files. Please check the relevant project files and rights.

[![CC BY 4.0](https://licensebuttons.net/l/by/4.0/88x31.png)](https://creativecommons.org/licenses/by/4.0/)

- 您可以自由地：**分享**（复制、发行、通过信息网络传播本作品）与 **改编**（二次创作、翻译、重排），包括商业用途。
- 唯需遵守：**署名 (Attribution)**——以合理方式标明原作者与译者，提供许可证链接，并说明是否对作品进行了修改。
- 不要求相同方式共享（无需 ShareAlike），亦无商业使用限制。
- 部分书籍目录附有 `LICENSE` 文件；转载与二次创作前请查阅相关文件。

- You are free to **Share** and **Adapt**, including commercially.
- Only requirement: **Attribution** — give appropriate credit to the original authors and translators, provide a link to the license, and indicate if changes were made.
- No ShareAlike or NonCommercial restriction applies.
- Some book directories include a `LICENSE` file; consult the relevant project before reuse.
