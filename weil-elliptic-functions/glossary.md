# Project Glossary: Elliptic Functions according to Eisenstein and Kronecker (André Weil, 1976)

Upstream skill commit verified: `78f046cee08ca3cebda6f185d9f8c422394e8044` (2026-12-02)

## Confirmed Conventions
- Use English half-width punctuation `, . ; : ! ? ( ) [ ]` throughout Chinese prose, headings, footnotes, captions, and `\newterm`.
- Use TeX double quotes `` ``...'' `` (never Unicode curly quotes).
- Eponymous terms keep original surname form: Abel 群, Eisenstein 级数, Eisenstein 求和, Kronecker 极限公式, Weierstrass $\wp$ 函数, Jacobi $\theta$ 函数, Dirichlet 级数, Dirichlet 特征, Poisson 求和公式, Fourier 级数, Fourier 变换, Bessel 函数, Legendre 关系, Hurwitz 整数, Hurwitz $\zeta$ 函数, Chowla--Selberg 公式, Pell 方程, Gauss 域, Hilbert 类域, Hecke 特征, Riemann $\zeta$ 函数, Dedekind $\eta$ 函数, Mellin 变换, Laurent 级数, Taylor 级数, Bernoulli 多项式, Bernoulli 数.
- Author/person names in historical prose keep original Latin spelling (Eisenstein, Kronecker, Euler, Gauss, Jacobi, Abel, Dirichlet, Riemann, Weierstrass, Hurwitz, Lerch, Lipschitz, Malmstén, Siegel, Chowla, Selberg, Hecke, Dedekind, Cantor, Cauchy, Watson, etc.).

## Core Terminology Table

| Source term | Preferred Chinese | `\newterm` key | Context / Notes |
|---|---|---|---|
| elliptic function | 椭圆函数 | `elliptic-function` | |
| trigonometric function | 三角函数 | `trigonometric-function` | |
| Eisenstein summation | Eisenstein 求和 | `eisenstein-summation` | simple: 单重 Eisenstein 求和; double: 双重 Eisenstein 求和 |
| lattice | 格 | `lattice` | discrete subgroup $W \subset \mathbf{C}$ of rank 2 |
| period lattice / lattice of periods | 周期格 | `period-lattice` | |
| sublattice | 子格 | `sublattice` | |
| upper half-plane | 上半平面 | `upper-half-plane` | |
| absolutely convergent | 绝对收敛 | `absolutely-convergent` | |
| uniformly convergent | 一致收敛 | `uniformly-convergent` | |
| power series | 幂级数 | `power-series` | |
| Laurent series | Laurent 级数 | `laurent-series` | |
| doubly periodic | 双周期的 | `doubly-periodic` | |
| addition theorem / addition formula | 加法定理 / 加法公式 | `addition-formula` | follow source: theorem→定理, formula→公式 |
| multiplication formula | 倍乘公式 | `multiplication-formula` | |
| infinite product | 无穷乘积 | `infinite-product` | |
| transformation formula | 变换公式 | `transformation-formula` | |
| modular group | 模群 | `modular-group` | confirmed-terminology |
| modular form | 模形式 | `modular-form` | confirmed-terminology |
| modular function | 模函数 | `modular-function` | |
| discriminant | 判别式 | `discriminant` | confirmed-terminology |
| complex multiplication | 复乘 | `complex-multiplication` | |
| complex multiplier | 复乘子 | `complex-multiplier` | Weil's term $\omega$ in Ch. V §6 |
| imaginary quadratic field | 虚二次域 | `imaginary-quadratic-field` | |
| real quadratic field | 实二次域 | `real-quadratic-field` | |
| ideal class | 理想类 | `ideal-class` | |
| class number | 类数 | `class-number` | |
| class field | 类域 | `class-field` | |
| norm | 范数 | `norm` | $N(\mathfrak{a})$ |
| trace | 迹 | `trace` | |
| unit (of a number field) | 单位 | `unit` | fundamental unit: 基本单位 |
| character | 特征 | `character` | confirmed-terminology |
| quasicharacter | 拟特征 | `quasicharacter` | Ch. VII §10 |
| conductor | 导子 | `conductor` | confirmed-terminology |
| primitive character | 本原特征 | `primitive-character` | |
| quadratic reciprocity | 二次互反律 | `quadratic-reciprocity` | |
| Kronecker symbol | Kronecker 符号 | `kronecker-symbol` | |
| Legendre symbol | Legendre 符号 | `legendre-symbol` | |
| gamma-function | $\Gamma$ 函数 | `gamma-function` | |
| zeta-function | $\zeta$ 函数 | `zeta-function` | |
| theta-function | $\theta$ 函数 | `theta-function` | |
| Bessel function | Bessel 函数 | `bessel-function` | |
| Bernoulli polynomial | Bernoulli 多项式 | `bernoulli-polynomial` | |
| Bernoulli number | Bernoulli 数 | `bernoulli-number` | |
| Hurwitz number | Hurwitz 数 | `hurwitz-number` | |
| Fourier series | Fourier 级数 | `fourier-series` | |
| Fourier transform | Fourier 变换 | `fourier-transform` | |
| Poisson summation | Poisson 求和 | `poisson-summation` | |
| Mellin transform | Mellin 变换 | `mellin-transform` | |
| Dirichlet series | Dirichlet 级数 | `dirichlet-series` | |
| L-series / L-function | $L$ 级数 / $L$ 函数 | `l-series` | |
| analytic continuation | 解析延拓 | `analytic-continuation` | |
| functional equation | 函数方程 | `functional-equation` | |
| meromorphic | 亚纯的 | `meromorphic` | |
| holomorphic | 全纯的 | `holomorphic` | |
| entire function | 整函数 | `entire-function` | |
| pole | 极点 | `pole` | simple pole: 单极点 |
| residue | 留数 | `residue` | |
| distribution | 分布 | `distribution` | Ch. VII §10, Ch. VIII §§16–18 (Schwartz distribution) |
| tempered distribution | 缓增分布 | `tempered-distribution` | |
| torus | 环面 | `torus` | |
| positive definite quadratic form | 正定二次型 | `positive-definite-quadratic-form` | |
| binary quadratic form | 二元二次型 | `binary-quadratic-form` | |
| Kronecker's limit-formula | Kronecker 极限公式 | `kronecker-limit-formula` | first / second limit-formula: 第一 / 第二极限公式 |
| Pell's equation | Pell 方程 | `pell-equation` | |
| Chowla--Selberg formula | Chowla--Selberg 公式 | `chowla-selberg-formula` | |
| lemniscate | 双纽线 | `lemniscate` | |
| algebraic integer | 代数整数 | `algebraic-integer` | |
| integral over | 在 ... 上整 | `integral-over` | |
| differential operator | 微分算子 | `differential-operator` | |
| Laplace operator / Laplacian | Laplace 算子 | `laplacian` | |
| Euler's constant | Euler 常数 | `euler-constant` | |
| asymptotic expansion | 渐近展开 | `asymptotic-expansion` | |
