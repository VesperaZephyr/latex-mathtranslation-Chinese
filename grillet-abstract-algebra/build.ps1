$ErrorActionPreference='Stop'
Set-Location -LiteralPath $PSScriptRoot
function Build-TeX { xelatex -interaction=nonstopmode -halt-on-error -file-line-error -recorder main.tex; if($LASTEXITCODE -ne 0){throw 'XeLaTeX failed'} }
Build-TeX
makeindex main.idx
if($LASTEXITCODE -ne 0){throw 'makeindex failed'}
Build-TeX
Build-TeX
