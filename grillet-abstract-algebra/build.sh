#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
xelatex -interaction=nonstopmode -halt-on-error -file-line-error -recorder main.tex
makeindex main.idx
xelatex -interaction=nonstopmode -halt-on-error -file-line-error -recorder main.tex
xelatex -interaction=nonstopmode -halt-on-error -file-line-error -recorder main.tex
