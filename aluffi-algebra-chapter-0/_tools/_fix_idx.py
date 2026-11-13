#!/usr/bin/env python3
# -*- coding: utf-8 -*-
r"""
_fix_idx.py — 修复 xindy 会因空排序键崩溃的索引条目 (精确修复已知项)。

背景: xindy (-I xelatex) 对任一层级排序键做标记剥离后若结果为空, 会致命报错
"CHAR: index 0 should be less than the length of the string".
经对真实索引逐条 texindy 实测, 当前书稿中仅以下 6 个裸符号条目触发该错误
(它们的排序键经 xindy 剥离后为空):
    $\N$  $\Q$  $\R$  $\Z$  $\varinjlim$  $\varprojlim$
术语索引 (main) 已实测零崩溃。

本脚本在 splitindex 拆分后、texindy 处理前运行, 仅对上述 6 个排序键补一个
非空的、xindy 安全的 ASCII 排序键 (绝不改动显示层, 也不动其它任何条目),
使 xindy 正常排序且不与 \mathbb{N} 等剥离后为 "N" 的条目合并。

用法: python _fix_idx.py main-sym1.idx [main-main.idx ...]
就地覆盖写回; 行尾 (CRLF/LF) 与原文件保持一致。
"""
import re
import sys

# 已知会令 xindy 崩溃的排序键 -> 安全排序键 (语义化, 避免与他条合并)
SAFE_MAP = {
    r"$\N$": "mathbbN",
    r"$\Q$": "mathbbQ",
    r"$\R$": "mathbbR",
    r"$\Z$": "mathbbZ",
    r"$\varinjlim$": "varinjlim",
    r"$\varprojlim$": "varprojlim",
}

ENTRY_RE = re.compile(r"^(\\indexentry(?:\[[^\]]*\])?)\{(.*)\}\{(.*)\}\s*$")


def fix_level(level: str) -> str:
    """若层级排序键属于已知崩溃项, 替换为安全键; 否则原样返回。"""
    if "@" in level:
        key, disp = level.split("@", 1)
    else:
        key = disp = level
    if key in SAFE_MAP:
        return "%s@%s" % (SAFE_MAP[key], disp)
    return level


def fix_entry(line: str) -> str:
    m = ENTRY_RE.match(line)
    if not m:
        return line
    prefix, core, page = m.group(1), m.group(2), m.group(3)
    # 拆分 encap (如 |hyperpage): 最后一个 | 之后为 encap
    if "|" in core:
        levels_part, encap = core.rsplit("|", 1)
        encap_suffix = "|" + encap
    else:
        levels_part, encap_suffix = core, ""
    levels = levels_part.split("!")
    new_levels = [fix_level(lv) for lv in levels]
    # 仅当确有改动时才重构 (保证其它条目逐字节不变)
    if new_levels == levels:
        return line
    new_core = "!".join(new_levels) + encap_suffix
    return "%s{%s}{%s}" % (prefix, new_core, page)


def process(path: str):
    with open(path, "r", encoding="utf-8", newline="") as fh:
        lines = fh.read().split("\n")
    out = []
    n_fixed = 0
    for ln in lines:
        fixed = fix_entry(ln)
        if fixed != ln:
            n_fixed += 1
        out.append(fixed)
    with open(path, "w", encoding="utf-8", newline="") as fh:
        fh.write("\n".join(out))
    print("%s: 修复 %d 条" % (path, n_fixed))


def main():
    if len(sys.argv) < 2:
        print("用法: python _fix_idx.py <idx1> [idx2 ...]")
        sys.exit(2)
    for p in sys.argv[1:]:
        process(p)


if __name__ == "__main__":
    main()
