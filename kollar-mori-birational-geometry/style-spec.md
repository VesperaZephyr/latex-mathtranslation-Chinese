# 版式量测表（`style-spec.md`）

底本：`Birational Geometry of Algebraic Varieties (Kollár).pdf`（János Kollár & Shigefumi Mori, with the collaboration of C. H. Clemens and A. Corti, *Cambridge Tracts in Mathematics* 134, Cambridge University Press, 1998; 2008 digitally printed version, ISBN 978-0-521-63277-5 hardback / 978-0-521-06022-6 paperback; 262 PDF 物理页，无 PDF 书签，含隐形 OCR 层，故几何尺寸以 240 dpi 栅格实测为准）。

PDF SHA-256：`0be09abfc0de211faf71fe7736bd780eb17c67c6fa8f2fdc07a7928388f0c823`

页码映射：
- P1: 丛书半扉页（无印页码）
- P2: 空白页（仅在线版页脚）
- P3: 扉页（无印页码）
- P4: 版权页（无印页码）
- P5–P6: 目录 `Contents`（v–vi）
- P7–P8: 前言与致谢 `Preface` / `Acknowledgments`（vii–viii）
- P9–P14: 引言 `Introduction`（1–6，编号为 `0.x`）
- P15–P248: 第 1–7 章（7–240，恒满足 `印刷页 = 物理页 - 8`）
- P249–P255: 参考文献 `Bibliography`（241–247）
- P256: 空白页（248）
- P257–P262: 索引 `Index`（249–254）

| 项目 | 原书物理页 / 印刷页与观察 | 中文实现及偏差理由 | 样张页 / 最终页与复核 |
|---|---|---|---|
| 开本与版心 | 全部 262 页尺寸为 `432.0 × 648.0 bp` = `152.4 × 228.6 mm`（6×9 in），旋转 0°。双面排版，**`openany`**（第 2 章 P44/p.36、第 3 章 P82/p.74、第 5 章 P160/p.152 均起于偶数页）。版心宽 `109.6–110.0 mm`（左 `20.9 mm`，右 `21.5 mm`）；页眉首墨线 `16.3–16.5 mm`；正文首行 `23.3–23.6 mm`；正文末行 `202.1–206.1 mm`（正文高约 `179–182 mm`）。 | `paperwidth=152.4mm, paperheight=228.6mm, inner=21mm, outer=21.6mm, top=23.5mm, bottom=23.0mm, headheight=12pt, headsep=5mm, footskip=9mm`，`twoside, openany`。完全复现原书 6×9 in 开本与版心尺寸。 | 已复核（终版 244 页并排图 `.book/paired-full/`） |
| 页眉页脚 | 偶数页：左上页码，居中斜体章名（无横线）；奇数页：居中斜体“节号 + 节名”，右上页码（无横线）。章首页、前言首页、引言首页、参考文献首页、索引首页无页眉，页码居中置于页脚（墨线 `208.3–211.0 mm`）。目录首页无页眉、页码 `v` 居中页脚；目录续页（vi）左上 `vi`、居中斜体 `Contents`。 | `fancyhdr`：`body` 样式 `LE,RO` 放页码，`CE` 放 `\itshape`（西文）/直立楷体或宋体（中文）章名，`CO` 放节号+节名，`\headrulewidth=0pt`。`plain` 样式仅 `C` 放页码。长中文标题备短页眉防止与页码相碰。 | 已复核（P5/P6/P14/P15/P16/P40/P233/P242） |
| 字体与行距 | 经典 Computer Modern / Knuth TeX 风格（OCR 字体层标为 Times，但图像清晰显示为 CM 衬线体）。240 dpi 正文行顶到顶中位行距 `12.95–13.25 pt`（约 10pt CM + 3pt 行距）；正文字符墨高（含上下延）`~9.03 pt`；参考文献行距 `10.24–10.54 pt`；索引行距 `9.03 pt`。 | 正文字号 `10pt`，中文行距设为 `\linespread{1.20}\selectfont`。西文用 `Latin Modern Roman`，中文主体用 `FandolSong` 静态 OTF（避免可变字体权重问题），定理体用直立 `FandolKai`（严禁 `\itshape`！）；数学用默认 Computer Modern / `amsmath,amssymb,amsthm`。 | 已复核（0 缺字） |
| 标题和目录 | 章首页（P15/P44/P82）：无“Chapter”字样，居中粗体章号（P15 `1` 墨高 `11.74 pt`，比正文 `1.30×`，OCR 估 `16.96 pt`），下隔约 `5 mm` 居中正体（Regular）章标题（P15 墨高 `12.95 pt`，比正文 `1.43×`，OCR 估 `16.96 pt`），标题至首段留白约 `45 mm`（首段在 `y≈77 mm`）。引言/参考文献/索引首页（P9/P249/P257）：居中正体标题（`y≈28–33 mm`，OCR 估 `16.96–17.97 pt`，比正文 `1.55–1.64×`；中文无升降部差异，字号取 `16pt`–`17pt` 视觉体量等价），至首段留白约 `42–44 mm`。节标题（P16 `1.1 ...`）：居中粗体，OCR 字号约 `10.9 pt`、墨高 `9.33 pt`（比正文 `1.03×`–`1.15×`），中文用 `\fontsize{11.5pt}{15pt}\selectfont\bfseries` 居中以保持醒目层级。目录无引导点，章粗体、节正体、页码右对齐。 | 显式 `\fontsize{...}{...}\selectfont`：章号 `\fontsize{17pt}{20pt}\selectfont\bfseries`，章名 `\fontsize{16.5pt}{21pt}\selectfont`（居中，无“第…章”前缀；书签启用 `bookmarksnumbered=true` 保留可见章号 `1 ...`），章首 `afterskip=38mm`。节标题 `\fontsize{11.5pt}{15.5pt}\selectfont\bfseries` 居中。目录 `tocloft` 去引导点，章粗体、节正体，无编号前后置（前言、引言、文献、索引）保持直立楷体区分。 | 已复核（目录 p.5–6、书签树全齐） |
| 陈述和公式 | **双计数器（按章重置）**：(1) 统一陈述计数器 `kmitem`（`\thechapter.\arabic{kmitem}`），覆盖 `Theorem`、`Proposition`、`Lemma`、`Corollary`、`Definition`、`Remark`、`Example`、`Notation`、`Claim`、`Conjecture`、`Question`、`Observation` 及**粗体编号段落**；编号与类型名均粗体。(2) **独立公式计数器 `equation`**（`\thechapter.\arabic{equation}`），右置。(3) 证明头为直立 `证明:`，结尾空心方框 `\square`。引言视为第 `0` 章（`0.1`–`0.4`）。 | 使用 `amsthm` 自定义 `\newtheoremstyle{kmstatement}`（`\normalfont\kaishu`）与 `\newtheoremstyle{kmplain}`（`\normalfont`），主计数器 `kmitem` 按章重置（引言 `chapter=0`）。`equation` 按章重置，`\theequation=\thechapter.\arabic{equation}`。提供 `kmpara`、`proofof`、`kmstep`。 | 已复核（453 条目 + 11 式号连续无重无缺） |
| 图表与书末 | 书中图绝大多数为不编号居中插图；表（P179 定理 5.43 内）为不编号三线表。参考文献（P249–P255）为悬挂缩进 `[Abh56]`，索引（P257–P262）双栏紧凑。 | 交换图用 `tikz-cd`，几何示意图与 Dynkin 对偶图用原生 TikZ 重绘，表格用 `booktabs`。参考文献完整转录 154 条原语种著录（154/154 被引用）。索引以 `makeindex -s kollarmori.ist` 生成双栏 `\hyperpage` 可点击索引（152 条）。 | 已复核（P233–P244、表 5.43、全部图对） |
