\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{asakurabook}[2026/12/18 Original-style class for Asakura Encyclopedia of Analysis I: Classical Harmonic Analysis]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

% 原书为 A5 开本 (148mm x 210mm), 双面排版, 各章任意页起排 (openany: 第2章起于p.124偶页, 第4章起于p.310偶页)
\LoadClass[UTF8,a5paper,twoside,openany,10pt,fontset=fandol,scheme=plain]{ctexbook}

% ============ 版心与页边距 (实测原书 p.1-p.101: 版心宽 110mm, 内 20mm, 外 18mm) ============
\RequirePackage{geometry}
\geometry{
  paperwidth=148mm,
  paperheight=210mm,
  inner=20mm,
  outer=18mm,
  top=22mm,
  bottom=20mm,
  headheight=13pt,
  headsep=5mm,
  footskip=10mm
}

% ============ 基础宏包与字体 ============
\RequirePackage{amsmath,amssymb,amsthm,mathtools}
\allowdisplaybreaks[3]
\raggedbottom
\RequirePackage{etoolbox}
\RequirePackage{graphicx}
\RequirePackage{xcolor}
\RequirePackage{tikz}
\usetikzlibrary{calc}
\RequirePackage{fancyhdr}
\RequirePackage{titletoc}
\RequirePackage{chngcntr}
\RequirePackage{imakeidx}
\RequirePackage{paralist}
\RequirePackage{hyperref}

% 日文文献与罕见汉字回退字体支持 (原书参考文献保留日文原题)
\xeCJKsetup{AutoFallBack=true}
\IfFontExistsTF{Noto Serif CJK JP}{
  \setCJKfallbackfamilyfont{\CJKrmdefault}{Noto Serif CJK JP}
  \newCJKfontfamily\japonfont{Noto Serif CJK JP}
}{
  \setCJKfallbackfamilyfont{\CJKrmdefault}{HaranoAjiMincho-Regular.otf}
  \newCJKfontfamily\japonfont{HaranoAjiMincho-Regular.otf}
}
\IfFontExistsTF{Noto Sans CJK JP}
  {\setCJKfallbackfamilyfont{\CJKsfdefault}{Noto Sans CJK JP}}
  {\setCJKfallbackfamilyfont{\CJKsfdefault}{HaranoAjiGothic-Medium.otf}}
\newcommand{\jpref}{\japonfont}

% 适当放宽行距以适配中文 A5 阅读密度
\linespread{1.22}
\setlength{\parindent}{2\ccwd}
\setlength{\parskip}{0pt}
\emergencystretch=3em

% ============ 章节标题样式 (仿原书 p.13: 左对齐黑体, 章号与章名分行) ============
\ctexset{
  contentsname={目\quad 录},
  indexname={索引},
  bibname={参考文献},
  chapter={
    name={第 , 章},
    number=\arabic{chapter},
    aftername=\par\vspace{5mm},
    format=\raggedright\heiti\bfseries,
    nameformat=\fontsize{15pt}{18pt}\selectfont,
    titleformat=\fontsize{20pt}{26pt}\selectfont,
    beforeskip=16mm,
    afterskip=12mm,
    pagestyle=plain,
  },
  section={
    format=\raggedright\heiti\bfseries\fontsize{11.5pt}{15pt}\selectfont,
    aftername=\quad,
    beforeskip=14pt plus 4pt minus 2pt,
    afterskip=6pt plus 2pt minus 1pt,
  },
  subsection={
    format=\raggedright\heiti\bfseries\fontsize{10.5pt}{14pt}\selectfont,
    aftername=\quad,
    beforeskip=10pt plus 3pt minus 2pt,
    afterskip=4pt plus 1pt minus 1pt,
  },
  subsubsection={
    format=\raggedright\heiti\bfseries\fontsize{10pt}{13pt}\selectfont,
    aftername=\quad,
    beforeskip=8pt plus 2pt minus 2pt,
    afterskip=3pt plus 1pt,
  }
}

% 支持在目录中显示各章执笔人 (仿原书 p.9: 第 1 章  奇异积分入门  （薮田公三）  1)
% 同时章首页与页眉仅显示干净的章名
\newcommand{\chapterwithauthor}[3][]{%
  \def\asakura@short{#1}%
  \ifx\asakura@short\@empty
    \chapter[\texorpdfstring{#2\hfill\normalfont（#3）\hspace{1.2em}}{#2（#3）}]{#2}%
    \chaptermark{#2}%
  \else
    \chapter[\texorpdfstring{#2\hfill\normalfont（#3）\hspace{1.2em}}{#2（#3）}]{#2}%
    \chaptermark{#1}%
  \fi
}

% ============ 目录版式 (仿原书 p.9-12: 章条黑体无点线, 节/小节带引导点) ============
\setcounter{tocdepth}{2}
\contentsmargin{2em}
\titlecontents{chapter}[0pt]
  {\addvspace{9pt}\heiti\bfseries\fontsize{9.5pt}{13pt}\selectfont}
  {\contentspush{\thecontentslabel\hspace{1.2em}}}
  {}
  {\hfill\contentspage}
\titlecontents{section}[2.2em]
  {\addvspace{2pt}\normalfont\fontsize{9pt}{12.5pt}\selectfont}
  {\contentslabel{2.2em}}
  {\hspace*{-2.2em}}
  {\titlerule*[4pt]{.}\contentspage}
\titlecontents{subsection}[4.8em]
  {\addvspace{1pt}\normalfont\fontsize{8.5pt}{12pt}\selectfont}
  {\contentslabel{2.8em}}
  {\hspace*{-2.8em}}
  {\titlerule*[4pt]{.}\contentspage}

% ============ 页眉与页脚 (仿原书 p.14-15: 偶页左粗页码右章名, 奇页左节名右粗页码, 下附0.4pt细线) ============
\renewcommand{\chaptermark}[1]{\markboth{第~\thechapter~章\quad #1}{}}
\renewcommand{\sectionmark}[1]{\markright{\thesection\quad #1}}

\fancypagestyle{asakura}{%
  \fancyhf{}%
  \fancyhead[LE]{\small\bfseries\thepage}%
  \fancyhead[RE]{\small\nouppercase{\leftmark}}%
  \fancyhead[LO]{\small\nouppercase{\rightmark}}%
  \fancyhead[RO]{\small\bfseries\thepage}%
  \renewcommand{\headrulewidth}{0.4pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
% 章首页、前言首页、目录首页、索引首页无页眉页脚 (仿原书 p.3, p.9, p.13, p.393)
\fancypagestyle{plain}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\pagestyle{asakura}

% ============ 定理与证明环境 (仿原书 p.14-15: 黑体头+句点+正体宋体正文, 证明以实心黑方块结尾) ============
\newtheoremstyle{asakurathm}%
  {6pt plus 2pt minus 1pt}% Space above
  {6pt plus 2pt minus 1pt}% Space below
  {\normalfont}% Body font (原书正体)
  {}% Indent amount
  {\heiti\bfseries}% Theorem head font
  {.}% Punctuation after theorem head
  {0.5em}% Space after theorem head
  {\thmname{#1}\thmnumber{ #2}\thmnote{ (#3)}}% Head spec

\newtheoremstyle{asakuranonum}%
  {6pt plus 2pt minus 1pt}%
  {6pt plus 2pt minus 1pt}%
  {\normalfont}%
  {}%
  {\heiti\bfseries}%
  {.}%
  {0.5em}%
  {\thmname{#1}\thmnote{ (#3)}}%

\theoremstyle{asakurathm}
\newtheorem{theorem}{定理}[section]
\newtheorem{lemma}[theorem]{引理}
\newtheorem{proposition}[theorem]{命题}
\newtheorem{corollary}[theorem]{推论}
\newtheorem{definition}[theorem]{定义}
\newtheorem{example}[theorem]{例}
\newtheorem{note}[theorem]{注意}

\theoremstyle{asakuranonum}
\newtheorem*{remarknonum}{注}
\newtheorem*{remark}{注}

% 证明环境: 黑体 "证明" (无句点) + 1em 空距 + 实心黑方块 \blacksquare
\renewcommand{\proofname}{证明}
\renewcommand{\qedsymbol}{$\blacksquare$}
\renewenvironment{proof}[1][\proofname]{\par
  \pushQED{\qed}%
  \normalfont \topsep6\p@\@plus2\p@\relax
  \trivlist
  \item[{\hskip\labelsep\heiti\bfseries #1\quad}]\ignorespaces
}{%
  \popQED\endtrivlist\@endpefalse
}

% ============ 公式与交叉引用编号 ============
\numberwithin{equation}{section}

% ============ 参考文献样式 (保留正文各章末 \section*{参考文献}, 紧凑小号排版) ============
\patchcmd{\thebibliography}{\chapter*{\bibname}}{}{}{}
\AtBeginEnvironment{thebibliography}{\small\setlength{\itemsep}{2pt plus 1pt}}

% ============ 索引版式 (仿原书 p.393, p.395: 双栏+中缝竖线) ============
\makeindex[columns=2,columnsep=14pt,columnseprule=true,intoc]

% ============ 兼容命令与超链接默认配置 ============
\hypersetup{
  colorlinks=true,
  linkcolor=black,
  citecolor=black,
  urlcolor=black,
  bookmarksnumbered=true,
  bookmarksopen=true,
  bookmarksopenlevel=1
}

