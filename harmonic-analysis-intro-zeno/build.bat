@echo off
setlocal
pushd "%~dp0" || exit /b 1

xelatex -interaction=nonstopmode -file-line-error -halt-on-error main.tex || goto failed
biber main || goto failed
xelatex -interaction=nonstopmode -file-line-error -halt-on-error main.tex || goto failed

setlocal
set "LC_ALL=C"
set "LANG=C"
set "LC_CTYPE=C"
texindy -M texindy -I xelatex -C utf8 main.idx
if errorlevel 1 (
    endlocal
    goto failed
)
endlocal

xelatex -interaction=nonstopmode -file-line-error -halt-on-error main.tex || goto failed
set RERUN=/C:"Package rerunfilecheck Warning:" /C:"Label(s) may have changed." /C:"Rerun to get cross-references right"
findstr /I %RERUN% main.log >nul
if not errorlevel 1 (
    xelatex -interaction=nonstopmode -file-line-error -halt-on-error main.tex || goto failed
)
findstr /I /C:"Overfull" /C:"Missing character" /C:"undefined" /C:"multiply defined" %RERUN% main.log
if not errorlevel 1 goto failed
popd
exit /b 0

:failed
echo Build failed. See main.log and tool output.
popd
exit /b 1
