# 抽象代数（第二版） / Abstract Algebra

**Pierre Antoine Grillet** · Springer, 2007 · Graduate Texts in Mathematics 242

- ISBN: 978-0-387-71567-4（纸本）；978-0-387-71568-1（电子版）
- 中译：Fingolfin；OpenAI ChatGPT 辅助翻译与校核。
- 版本：2026-12-29，MathTime 双语术语修订版，698 页。

[阅读或下载中文译本 PDF](grillet-abstract-algebra-cn.pdf)

## 内容

本书由群及群的结构、环、域扩张与 Galois 理论入手，随后讨论有序域与赋值、交换环、模、半单性、投射模与内射模、构造、Ext 与 Tor、代数、格、泛代数及范畴。译本保留原书章节、习题、原书索引和独立编号的译校注，并附中文术语索引（中英双语）。

## 编译

将本目录完整下载，保留 `chapters/`、`figures/` 的相对路径。需要 XeLaTeX、CTeX、Fandol、MathTime Professional II（`mtpro2` lite）；西文字体 Times New Roman（缺失时使用 Liberation Serif）。

```sh
xelatex -interaction=nonstopmode -halt-on-error main.tex
makeindex main.idx
xelatex -interaction=nonstopmode -halt-on-error main.tex
xelatex -interaction=nonstopmode -halt-on-error main.tex
```

Windows 可运行 `build.ps1`，其他平台可运行 `build.sh`。不分发 MathTime 字体文件。

## 权利说明

原著版权归原权利人所有。此为非官方学习译本，不表示取得出版商授权；原著内容、原书封面和保留的图件不因本仓库的许可说明而获得再授权。请支持正版。此处仅收录中文译本及编译所需文件，不包含原书完整扫描、OCR 或内部审阅材料。
