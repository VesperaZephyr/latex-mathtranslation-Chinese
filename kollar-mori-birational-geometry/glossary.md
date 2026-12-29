# 项目术语表（`glossary.md`）

本项目依据 `/mathtranslation` 技能的 2026-12-23 双语术语表（`terminology.py`）、`confirmed-terminology.md`（香蕉空间优先原则）及 `terminology-exceptions.md` 制定。所有外文数学家姓氏在数学专名中一律保留拉丁原形（如 `Cartier 除子`、`Kodaira 消没定理`、`Mori 纲领`、`Du Val 奇点`、`Zariski 主定理`），不音译；汉语正文默认使用半角标点 `, . ; : ! ? ( ) [ ]`；代数“形式/型”在本书中统一取**形式**（微分形式、典范形式、齐次形式、双线性形式、二次形式均作“形式”）。

## 1. 基础与概形论术语

| 英文原词 | 选定中文 | 来源/义项 | 语境与说明 |
|---|---|---|---|
| algebraic variety | 代数簇 | confirmed / TS-0562 | — |
| algebraic space | 代数空间 | confirmed / TS-0559 | — |
| analytic space | 解析空间 | MMP 通行 | 复解析空间 |
| scheme | 概形 | confirmed / TS-0584 | — |
| irreducible | 不可约 | confirmed | — |
| reduced | 约化 | NEW-042 | `red X` 作约化子概形；禁译“既约” |
| smooth / non-singular | 光滑 / 非奇异 | NEW-040 | 随原文区分 `smooth` 与 `non-singular` |
| singular | 奇异 | NEW-043 | — |
| normal variety | 正规簇 | confirmed / TS-0678 | — |
| normalization | 正规化 | confirmed | 区分于类型论语境 |
| projective / proper / finite / flat morphism | 射影 / 紧合 / 有限 / 平坦态射 | confirmed (TS-0705/0707/0614/0621) | `proper` 依香蕉空间取“紧合态射”（TS-0707 别名“真态射”） |
| birational / bimeromorphic | 双有理 / 双亚纯 | confirmed / TS-0573 | — |
| rational map | 有理映射 | 通行 | 虚线箭头 $X \dashrightarrow Y$ |
| morphism | 态射 | confirmed / TS-1031 | 实线箭头 $X \to Y$ |
| dominant | 优势（支配） | 通行 | `dominant morphism` 作优势态射 |
| étale | 平展 | 通行 | 记 $\cong_{\et}$ |
| unramified / ramified | 非分歧 / 分歧 | 通行 | 覆叠语境 |
| generic point | 普遍点 | confirmed（香蕉空间） | TS-0628 别名“泛点” |
| general point / very general | 一般点 / 非常一般点 | 通行 | 与 `generic point`（普遍点）区分 |
| Zariski topology | Zariski 拓扑 | confirmed / TS-0546 | — |
| compact / quasi-compact / separated | 紧 / 拟紧 / 分离 | NEW-046 / TS-2815 / TS-2806 | — |
| sheaf / coherent / quasi-coherent / invertible | 层 / 凝聚 / 拟凝聚 / 可逆层 | confirmed | — |
| dualizing sheaf | 对偶化层 | confirmed / TS-0601 | 记 $\omega_X$ |
| line bundle / vector bundle | 线丛 / 向量丛 | NEW-005 / TS-0772 | 按原文用词区分“线丛”与“可逆层” |
| spectral sequence | 谱序列 | confirmed / TS-1095 | — |
| cohomology | 上同调 | confirmed / TS-0878 | — |
| local ring / localization / completion | 局部环 / 局部化 / 完备化 | confirmed | — |
| valuation / discrete valuation ring | 赋值 / 离散赋值环 | confirmed | — |
| Cohen–Macaulay (CM) / Gorenstein | Cohen–Macaulay / Gorenstein | 专名原形 | — |
| pullback / pushforward | 拉回 / 前推 | confirmed | — |
| base change | 换基 | confirmed | — |
| support | 支集 | 通行 | $\Supp D$ |
| embedding dimension | 嵌入维数 | 通行 | $\mathrm{embdim}$ |

## 2. 除子、相交论与双有理几何核心术语

| 英文原词 | 选定中文 | 来源/义项 | 语境与说明 |
|---|---|---|---|
| divisor / prime / effective / exceptional divisor | 除子 / 素除子 / 有效除子 / 例外除子 | confirmed / TS-0598/0602/0607 | — |
| Cartier / Weil / $\QQ$-Cartier divisor | Cartier / Weil / $\QQ$-Cartier 除子 | confirmed / TS-0488/0541 | — |
| $\QQ$-factorial | $\QQ$-因子 | 通行 | 每个 $\QQ$-除子均为 $\QQ$-Cartier |
| canonical class / divisor / bundle | 典范类 / 典范除子 / 典范丛 | confirmed / TS-0575 | $K_X$ |
| canonical ring | 典范环 | 通行 | — |
| linear equivalence ($\sim$) / numerical equivalence ($\equiv$) | 线性等价 / 数值等价 | 通行 | 相对版为线性 $f$-等价 ($\sim_f$) 与数值 $f$-等价 ($\equiv_f$) |
| ample / very ample | 丰沛 / 极丰沛 | confirmed / TS-0564 | — |
| nef | 数值有效 (nef) | 通行 | 首现注 nef，后文统一用 `nef` 或“数值有效” |
| big divisor | 大除子 | 通行 | $f$-大除子 |
| basepoint-free / base locus | 无基点 / 基迹 | 通行 | 基点自由定理 → 无基点定理 |
| intersection number | 相交数 | 通行 | $(L_1 \cdots L_d \cdot Z)$ |
| linear system | 线性系 | 通行 | $|D|$ |
| plurigenera / Kodaira dimension | 多重亏格 / Kodaira 维数 | 通行 | $\kappa(X)$ |
| round down / round up / fractional part | 下取整 / 上取整 / 小数部分 | 通行 | $\lfloor D\rfloor, \lceil D\rceil, \{D\}$ |
| birational transform (proper/strict transform) | 双有理变换（严格变换） | 通行 | Kollár–Mori 显式采用 `birational transform`，记 $f_*(Z)$ 及 $g_*^{-1}(Z)$ |
| blow-up / weighted blow-up / symbolic blow-up | 爆破 / 加权爆破 / 符号爆破 | confirmed / TS-0574 | — |
| exceptional set | 例外集 | 通行 | $\Ex(f)$ |
| resolution of singularities / minimal resolution | 奇点消解 / 极小消解 | confirmed / TS-0727/1022 | TS-0727 别名“奇点解消” |
| simple normal crossing (snc) divisor | 简单正规交叉除子 (snc) | 通行 | — |
| log resolution | 对数消解 | 通行 | — |
| algebraic equivalence | 代数等价 | 通行 | — |
| rational curve | 有理曲线 | 通行 | — |
| ruled surface / del Pezzo surface / K3 surface / Fano variety | 直纹曲面 / del Pezzo 曲面 / K3 曲面 / Fano 簇 | confirmed / TS-0499/0517 | — |
| cone of curves ($\NE(X)$, $\NEbar(X)$) | 曲线锥（闭曲线锥） | 通行 | — |
| extremal ray | 极射线 | 通行 | — |
| contraction (divisorial / small / fiber type / flipping / flopping) | 收缩（除子收缩 / 小收缩 / 纤维型收缩 / flip 收缩 / flop 收缩） | 通行 | — |
| minimal model / Minimal Model Program (MMP) | 极小模型 / 极小模型纲领 (MMP) | confirmed / TS-1740 | 亦称 Mori 纲领 |
| canonical model / weak canonical model | 典范模型 / 弱典范模型 | 通行 | — |
| flip / flop | 翻转型 (flip) / 翻转 (flop) | 通行 | 为避免中文混淆，首现明确定义并在正文中保留 `flip` 与 `flop`（如 `flip`、`flop`、`flipping contraction` → `flip` 收缩、`flopping contraction` → `flop` 收缩）！ |
| crepant | 零差异 (crepant) | 通行 | 首现注 `crepant`，后文作 `crepant` |
| discrepancy / total discrepancy | 差异 / 总差异 | 通行 | $\discrep(X, \Delta)$ |
| log pair | 对数对 | 通行 | $(X, \Delta)$ |
| terminal / canonical | 终端 / 典范 | 通行 | 奇点类型 |
| klt (Kawamata log terminal) | Kawamata 对数终端 (klt) | 通行 | — |
| plt (purely log terminal) | 纯对数终端 (plt) | 通行 | — |
| dlt (divisorial log terminal) | 除子对数终端 (dlt) | 通行 | — |
| lc (log canonical) | 对数典范 (lc) | 通行 | — |
| Du Val singularity / compound Du Val (cDV) | Du Val 奇点 / 复合 Du Val (cDV) 奇点 | 专名原形 | — |
| rational singularity / elliptic singularity | 有理奇点 / 椭圆奇点 | 通行 | — |
| quotient singularity / cyclic cover | 商奇点 / 循环覆叠 | 通行 | — |
| dual graph / extended dual graph | 对偶图 / 扩充对偶图 | 通行 | — |
| adjunction / inversion of adjunction | 伴随 / 伴随逆定理 | confirmed / TS-0832 | 伴随公式 / 伴随反演 |
| semi-stable / semi-stable reduction / semi-stable flip | 半稳定 / 半稳定约化 / 半稳定 flip | 通行 | — |
| deformation / versal / miniversal | 形变 / 万能 (versal) / 极小万能 (miniversal) | 通行 | 区分 universal（万有）与 versal（万能） |
| Kodaira vanishing theorem | Kodaira 消没定理 | 专名原形 | `vanish` 禁译“湮没” |
| basepoint-free theorem | 无基点定理 | 通行 | — |
| cone theorem / rationality theorem / non-vanishing theorem | 锥定理 / 有理性定理 / 非消没定理 | 通行 | — |
| abundance conjecture | 丰度猜想 | 通行 | — |
| Bend and Break | 弯曲与折断 (Bend and Break) | 通行 | — |
| Rigidity Lemma | 刚性引理 | 通行 | — |
| indeterminacy | 不确定点集 / 不定性 | 通行 | — |
| b-divisor / complement | — / 补 (complement) | 通行 | 1-补 (`1-complement`) |
| Zariski's Main Theorem | Zariski 主定理 | 专名原形 | — |
| Hodge Index Theorem | Hodge 指数定理 | 专名原形 | — |
| Néron–Severi group | Néron–Severi 群 | 专名原形 | — |
| Frobenius endomorphism | Frobenius 自同态 | 专名原形 | — |
| general elephant | 一般象 | 通行 | 偶见 |
| termination | 终止性 | 通行 | — |
