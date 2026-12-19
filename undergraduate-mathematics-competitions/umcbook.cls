% !TeX program = xelatex
% umcbook.cls - Springer Problem Books in Mathematics style Chinese XeLaTeX class
% Faithfully modeled on: V. Brayman & A. Kukush,
%   Undergraduate Mathematics Competitions (1995-2016), 2nd ed., Springer, 2017.
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{umcbook}[2026/12/18 v1.0 Springer PBM source-style Chinese translation class]

\LoadClass[10pt,twoside,openany]{book}

% --- Encoding & Chinese Support ---
\RequirePackage[UTF8,fontset=none,scheme=plain,heading=false]{ctex}
\RequirePackage{fontspec}
\RequirePackage{amsmath,amssymb,amsthm,mathtools}
\RequirePackage{mathrsfs}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\usetikzlibrary{calc,arrows.meta,patterns,decorations.markings}
\RequirePackage{xcolor}
\RequirePackage{geometry}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{tocloft}
\RequirePackage{enumitem}
\RequirePackage{multicol}
\RequirePackage{etoolbox}
\RequirePackage[colorlinks=true,
  linkcolor=springerlink,
  citecolor=springerlink,
  urlcolor=springerlink,
  bookmarks=true,
  bookmarksnumbered=true,
  bookmarksopen=true,
  pdfpagemode=UseOutlines,
  pdftitle={大学生数学竞赛试题与解答 (1995--2016)},
  pdfauthor={Volodymyr Brayman, Alexander Kukush}]{hyperref}
\RequirePackage{bookmark}

% --- Springer PBM Palette (measured from cover & interior) ---
\definecolor{pbmYellow}{RGB}{246,232,135}
\definecolor{pbmYellowLight}{RGB}{251,244,185}
\definecolor{pbmNavy}{RGB}{0,51,102}
\definecolor{pbmOlive}{RGB}{140,132,68}
\definecolor{springerlink}{RGB}{0,72,140}
\definecolor{pbmShade}{gray}{0.88}

% --- Fonts (matching Springer Times-like serif + clean sans + Noto CJK) ---
\setmainfont{TeX Gyre Termes}[
  Ligatures=TeX,
  Scale=1.0
]
\setsansfont{Latin Modern Sans}[
  Ligatures=TeX,
  Scale=0.95
]
\setmonofont{Latin Modern Mono}[Scale=0.92]

\setCJKmainfont{FandolSong-Regular}[
  Extension=.otf,
  UprightFont=FandolSong-Regular,
  BoldFont=FandolSong-Bold,
  ItalicFont=FandolKai-Regular,
  Scale=0.92
]
\setCJKsansfont{Noto Sans CJK SC}[
  BoldFont=Noto Sans CJK SC Bold,
  ItalicFont=Noto Sans CJK SC,
  Scale=0.92
]
\setCJKmonofont{Noto Sans Mono CJK SC}[Scale=0.90]

% --- Page Geometry (source PDF: 453.543 x 683.15 bp = 160mm x 241mm) ---
\geometry{
  paperwidth=160mm,
  paperheight=241mm,
  inner=20mm,
  outer=20mm,
  top=21mm,
  bottom=22mm,
  headheight=14pt,
  headsep=8mm,
  footskip=10mm
}

% --- Paragraph & Line Spacing ---
\linespread{1.22}
\setlength{\parindent}{1.5em}
\setlength{\parskip}{0pt}
\raggedbottom
\sloppy

% --- Chinese Section Names ---
\renewcommand{\contentsname}{目\quad 录}
\renewcommand{\bibname}{参考文献}
\RequirePackage{caption}
\renewcommand{\figurename}{图}

% --- Current running header state ---
\newcommand{\umc@runtitle}{}
\newcommand{\umc@chapterdoi}{}
\newcommand{\setchapterdoi}[1]{\renewcommand{\umc@chapterdoi}{#1}}
\newcommand{\setruntitle}[1]{\renewcommand{\umc@runtitle}{#1}}

% --- Page Styles (mirroring Springer PBM running heads & chapter openers) ---
\fancypagestyle{umcbody}{%
  \fancyhf{}
  \fancyhead[LE]{\small\thepage}
  \fancyhead[RO]{\small\thepage}
  \fancyhead[RE]{\small\umc@runtitle}
  \fancyhead[LO]{\small\umc@runtitle}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}

\fancypagestyle{umcchapter}{%
  \fancyhf{}
  \fancyfoot[L]{%
    \parbox[b]{0.82\textwidth}{%
      \fontsize{7.5}{9.5}\selectfont\raggedright
      \textcopyright\ 原著 Springer International Publishing AG 2017\\
      V. Brayman, A. Kukush 著, 《大学生数学竞赛 (1995--2016)》中文试译工程%
      \ifdefempty{\umc@chapterdoi}{}{\\ 原书 DOI: \umc@chapterdoi}%
    }%
  }
  \fancyfoot[R]{\small\thepage}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}

\fancypagestyle{umcfront}{%
  \fancyhf{}
  \fancyhead[LE]{\small\thepage}
  \fancyhead[RO]{\small\thepage}
  \fancyhead[RE]{\small\umc@runtitle}
  \fancyhead[LO]{\small\umc@runtitle}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}

\fancypagestyle{umcfrontplain}{%
  \fancyhf{}
  \fancyfoot[R]{\small\thepage}
  \renewcommand{\headrulewidth}{0pt}
  \renewcommand{\footrulewidth}{0pt}
}

\pagestyle{umcbody}

% --- Part Opening (right-aligned bold recto, matching original Part I / Part II) ---
\newcommand{\umcpart}[2]{%
  \cleardoublepage
  \thispagestyle{empty}
  \phantomsection
  \addcontentsline{toc}{part}{\texorpdfstring{#1\quad #2}{#1 #2}}%
  \vspace*{18mm}
  \begin{flushright}
    {\fontsize{20}{24}\selectfont\bfseries #1\par}
    \vspace{2mm}
    {\fontsize{20}{24}\selectfont\bfseries #2\par}
  \end{flushright}
  \clearpage
}

% --- Year Chapter Opening (top-left bold year + generous drop, matching original p. 3, 7, 75, 83) ---
\newcommand{\umcyear}[3]{%
  % #1 = year (e.g., 1995), #2 = prefix (prob or sol), #3 = DOI suffix
  \clearpage
  \renewcommand{\umc@runtitle}{#1}%
  \renewcommand{\umc@chapterdoi}{#3}%
  \thispagestyle{umcchapter}%
  \phantomsection
  \hypertarget{#2-year-#1}{}%
  \addcontentsline{toc}{chapter}{#1}%
  \vspace*{6mm}
  {\noindent\fontsize{22}{26}\selectfont\bfseries #1\par}
  \vspace{34mm}
}

% --- Unnumbered Chapter for Foreword / Preface / References / Index ---
\newcommand{\umcfrontchapter}[2]{%
  % #1 = title, #2 = include in TOC? (yes/no)
  \clearpage
  \renewcommand{\umc@runtitle}{#1}%
  \renewcommand{\umc@chapterdoi}{}%
  \thispagestyle{empty}%
  \phantomsection
  \ifstrequal{#2}{yes}{\addcontentsline{toc}{chapter}{\texorpdfstring{#1}{#1}}}{}%
  \vspace*{6mm}
  {\noindent\fontsize{19}{23}\selectfont\bfseries #1\par}
  \vspace{18mm}
}

\newcommand{\umcbackchapter}[2]{%
  \clearpage
  \renewcommand{\umc@runtitle}{#1}%
  \renewcommand{\umc@chapterdoi}{#2}%
  \thispagestyle{umcchapter}%
  \phantomsection
  \addcontentsline{toc}{chapter}{#1}%
  \vspace*{6mm}
  {\noindent\fontsize{19}{23}\selectfont\bfseries #1\par}
  \vspace{18mm}
}

% --- Problem & Solution Environments with Bidirectional Links ---
% Problem: bold number with dot, upright body, optional grade tag, links forward to solution
\newenvironment{umcprob}[3][]{%
  % #1 = optional grade tag (e.g., 1 年级), #2 = year, #3 = problem number
  \par\medskip
  \noindent\hypertarget{prob-#2-#3}{}%
  \textbf{\hyperlink{sol-#2-#3}{#3.}}%
  \ifstrempty{#1}{\ }{\ (#1)\ }%
  \ignorespaces
}{%
  \par\medskip
}

% Solution: bold number without dot (matching Springer Part II p. 75, 83, 90), links back to problem
\newenvironment{umcsol}[2]{%
  % #1 = year, #2 = problem number
  \par\medskip
  \noindent\hypertarget{sol-#1-#2}{}%
  \textbf{\hyperlink{prob-#1-#2}{#2}}\ %
  \ignorespaces
}{%
  \par\medskip
}

% Answer line (matching Springer italic "Answer:" style)
\newcommand{\umcanswer}[1]{%
  \par\smallskip\noindent\textit{答案:}\ #1\par
}

% Remark line (matching Springer "Remark 1" style)
\newenvironment{umcremark}[1][注]{%
  \par\medskip\noindent\textit{#1}\quad\ignorespaces
}{%
  \par\medskip
}

% Proposer note at end of year (small caps style matching p. 5)
\newcommand{\umcproposers}[1]{%
  \par\bigskip\noindent\hspace*{1.2em}{\small #1}\par
}

% Cross-reference helpers
\newcommand{\probref}[2]{\hyperlink{prob-#1-#2}{#2}}
\newcommand{\probrefyear}[2]{\hyperlink{prob-#1-#2}{#1\,(#2)}}
\newcommand{\solref}[2]{\hyperlink{sol-#1-#2}{#2}}

% --- Table of Contents Styling (matching original pp. xiii-xiv) ---
\renewcommand{\cftpartfont}{\bfseries\normalsize}
\renewcommand{\cftpartpagefont}{\bfseries\normalsize}
\setlength{\cftbeforepartskip}{10pt}
\renewcommand{\cftchapfont}{\bfseries\normalsize}
\renewcommand{\cftchappagefont}{\normalfont\normalsize}
\setlength{\cftbeforechapskip}{2.5pt}
\renewcommand{\cftchapdotsep}{\cftdotsep}
\renewcommand{\cftpartleader}{\hfill}
\renewcommand{\cftpartafterpnum}{\cftparfillskip}
\setcounter{tocdepth}{0}

% --- Cover Page (faithfully recreating Springer PBM yellow/navy cover, NO watermark) ---
\newcommand{\makeumccover}{%
  \thispagestyle{empty}%
  \begin{tikzpicture}[remember picture, overlay]
    % Background pale yellow
    \fill[pbmYellow] (current page.south west) rectangle (current page.north east);
    % Left paler vertical strip
    \fill[pbmYellowLight] (current page.south west) rectangle ([xshift=15mm,yshift=-110mm]current page.north west);
    % Top navy banner
    \fill[pbmNavy] (current page.north west) rectangle ([yshift=-15mm]current page.north east);
    % Navy structural hairline rules
    \draw[pbmNavy, line width=0.6pt] ([xshift=15mm,yshift=-15mm]current page.north west) -- ([xshift=15mm]current page.south west);
    \draw[pbmNavy, line width=0.6pt] ([yshift=-75mm]current page.north west) -- ([yshift=-75mm]current page.north east);
    \draw[pbmNavy, line width=0.6pt] ([yshift=-110mm]current page.north west) -- ([xshift=15mm,yshift=-110mm]current page.north west);
    % Series title in top bar
    \node[anchor=west, text=white, font=\sffamily\bfseries\fontsize{10.5}{12}\selectfont]
      at ([xshift=22mm,yshift=-7.5mm]current page.north west) {Problem Books in Mathematics · 数学问题丛书};
    % Authors
    \node[anchor=south west, text=pbmNavy, align=left,
          font=\sffamily\fontsize{16}{20}\selectfont]
      at ([xshift=22mm,yshift=-68mm]current page.north west)
      {Volodymyr Brayman\\Alexander Kukush};
    % Main Chinese Title
    \node[anchor=north west, text=pbmNavy, align=left,
          font=\sffamily\bfseries\fontsize{26}{34}\selectfont]
      at ([xshift=22mm,yshift=-83mm]current page.north west)
      {大学生数学竞赛\\[-1pt]试题与解答\\(1995--2016)};
    % Subtitle
    \node[anchor=north west, text=pbmOlive, align=left,
          font=\sffamily\fontsize{13}{17}\selectfont]
      at ([xshift=22mm,yshift=-146mm]current page.north west)
      {基辅塔拉斯·舍甫琴科国立大学\\[-1pt]
       \textit{Undergraduate Mathematics Competitions}\\[-1pt]
       \textit{(Taras Shevchenko National University of Kyiv)}};
    % Edition
    \node[anchor=north west, text=pbmOlive, font=\sffamily\itshape\fontsize{13}{16}\selectfont]
      at ([xshift=22mm,yshift=-180mm]current page.north west)
      {第 2 版 · 完整中文译本 (1995--2016)};
    % Bottom right subtle note (no Springer logo/watermark fabricated)
    \node[anchor=south east, text=pbmNavy, align=right,
          font=\sffamily\fontsize{8.5}{11}\selectfont]
      at ([xshift=-16mm,yshift=14mm]current page.south east)
      {原著: Springer International Publishing AG, 2017\\
       XeLaTeX 中文排印 · 按原书版式定制};
  \end{tikzpicture}%
  \clearpage
}

% --- Enumitem Defaults ---
\setlist[enumerate]{itemsep=2pt,topsep=4pt,parsep=0pt,leftmargin=2em}
\setlist[itemize]{itemsep=2pt,topsep=4pt,parsep=0pt,leftmargin=1.5em}

\endinput
