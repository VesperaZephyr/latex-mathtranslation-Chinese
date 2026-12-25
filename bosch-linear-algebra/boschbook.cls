\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{boschbook}[2026/12/19 Chinese source-style class for Bosch Lineare Algebra 5e]
% Derived from measured pages of Siegfried Bosch, Lineare Algebra (5. Aufl.,
% Springer Spektrum, 2014): 168 x 240 mm trim, symmetric airy margins,
% ruleless Lehrbuch running heads with outer page numbers, bare section-local
% theorem numbering, KaiTi statements, upright definitions, and italic-lead proofs.

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

\LoadClass[UTF8,scheme=plain,fontset=fandol,twoside,openright,10pt]{ctexbook}

% ----- Page geometry (168 x 240 mm, matching Springer Spektrum 2014) -----
% Original textwidth is ~113.7 mm (27 mm inner/outer). For Chinese math with
% wide 16-column matrices in Chapter 3, margins are slightly relaxed to 20 mm
% (128 mm textwidth) to avoid uniform shrinking; documented in style-spec.md.
\RequirePackage{geometry}
\geometry{
  paperwidth=168mm,
  paperheight=240mm,
  inner=20mm,
  outer=20mm,
  top=24mm,
  bottom=22mm,
  headheight=14pt,
  headsep=7mm,
  footskip=10mm
}

% ----- Math, colors, tables, diagrams -----
\RequirePackage{anyfontsize}
\RequirePackage{amsmath,amssymb,amsthm}
\RequirePackage[centercolon]{mathtools}
\RequirePackage{dsfont}
\RequirePackage{paralist}
\RequirePackage{xcolor}
\definecolor{boschlink}{RGB}{24,72,126}
\definecolor{boschred}{RGB}{217,45,39}
\definecolor{boschyellow}{RGB}{248,236,122}
\definecolor{boschgold}{RGB}{194,148,28}
\definecolor{boschink}{RGB}{32,32,36}
\definecolor{boschmuted}{RGB}{96,98,106}

\RequirePackage{graphicx}
\RequirePackage{tikz}
\RequirePackage{emptypage}
\RequirePackage{fancyhdr}

% ----- Safe CJK font fallbacks for optional Windows fonts -----
\xeCJKsetup{AutoFallBack=true}
\newCJKfontfamily\thmheiti[AutoFakeBold=true]{FandolHei-Regular.otf}
\newCJKfontfamily\pffont[AutoFakeBold=true]{FandolKai-Regular.otf}
\newCJKfontfamily\emfont[AutoFakeBold=true]{FandolHei-Regular.otf}
\IfFontExistsTF{SimHei}{%
  \setCJKfamilyfont{coverfont}{SimHei}%
}{%
  \setCJKfamilyfont{coverfont}[BoldFont=FandolHei-Bold.otf]{FandolHei-Regular.otf}%
}
% ctexbook with fontset=fandol already provides \songti, \heiti, \kaishu, \fangsong.

% ----- Line spacing and Chinese paragraph indent -----
\linespread{1.22}
\setlength{\parindent}{2em}
\setlength{\emergencystretch}{3em}

% ----- Chapter and section titles (matching Springer Lehrbuch style) -----
\ctexset{
  chapter={
    name={,.},
    number=\arabic{chapter},
    format=\raggedright\Large\bfseries,
    aftername=\quad,
    beforeskip=18pt,
    afterskip=24pt,
    pagestyle=plain,
    fixskip=true
  },
  section={
    number=\thechapter.\arabic{section},
    format=\raggedright\large\bfseries,
    aftername=\quad,
    beforeskip=18pt plus 4pt minus 2pt,
    afterskip=10pt plus 2pt,
    fixskip=true
  },
  subsection={
    format=\raggedright\normalsize\bfseries,
    aftername=\quad,
    beforeskip=12pt plus 3pt minus 2pt,
    afterskip=6pt plus 2pt,
    fixskip=true
  },
  contentsname={目录},
  indexname={名词索引暨德汉术语对照}
}

% Make unnumbered chapters (preface, appendices, index) keep clean headings
\renewcommand{\tableofcontents}{%
  \if@twocolumn\@restonecoltrue\onecolumn\else\@restonecolfalse\fi
  \chapter*{\contentsname}%
  \markboth{\contentsname}{\contentsname}%
  \@starttoc{toc}%
  \if@restonecol\twocolumn\fi
}

% ----- Running heads and folios (ruleless Lehrbuch style) -----
% Even pages:  <page>   1. 向量空间
% Odd pages:   3.2 Gauss 消元法与矩阵的秩   <page>
% Chapter openings, TOC, and Index openings use plain (empty) just like Bosch.
\renewcommand{\chaptermark}[1]{%
  \markboth{\if@mainmatter\thechapter.\ #1\else #1\fi}{#1}%
}
\renewcommand{\sectionmark}[1]{%
  \markright{\if@mainmatter\thesection\ #1\else #1\fi}%
}

\fancypagestyle{boschbody}{%
  \fancyhf{}%
  \fancyhead[LE]{\small\thepage\qquad\nouppercase{\leftmark}}%
  \fancyhead[RO]{\small\nouppercase{\rightmark}\qquad\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\fancypagestyle{frontbody}{%
  \fancyhf{}%
  \fancyhead[LE]{\small\thepage\qquad\nouppercase{\leftmark}}%
  \fancyhead[RO]{\small\nouppercase{\leftmark}\qquad\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\pagestyle{boschbody}

% ----- Keep math operators and empty set clean -----
\AtBeginDocument{%
  \renewcommand{\Re}{\operatorname{Re}}%
  \renewcommand{\Im}{\operatorname{Im}}%
  \renewcommand{\emptyset}{\ensuremath{\varnothing}}%
}

% ----- Theorem environments (Bosch shared section-local bare counter) -----
% Heading shows bare section-local number (e.g., 定义 1, 定理 4, 推论 12).
% Cross-references use \mtref{thm:1.5.8} -> 1.5/8 (clickable).
\newtheoremstyle{boschstatement}
  {8pt}{8pt}{\kaishu}{}{\bfseries}{.}{0.6em}
  {\thmname{#1}\thmnumber{ #2}\thmnote{ \normalfont\bfseries(#3)}}
\newtheoremstyle{boschdefinition}
  {8pt}{8pt}{\normalfont}{}{\bfseries}{.}{0.6em}
  {\thmname{#1}\thmnumber{ #2}\thmnote{ \normalfont\bfseries(#3)}}
\newtheoremstyle{boschproof}
  {6pt}{8pt}{\normalfont}{}{\kaishu\bfseries}{.}{0.6em}
  {\thmname{#1}\thmnote{ (#3)}}

\theoremstyle{boschstatement}
\newtheorem{theorem}{定理}[section]
\newtheorem{bigtheorem}[theorem]{大定理}
\newtheorem{lemma}[theorem]{引理}
\newtheorem{corollary}[theorem]{推论}
\newtheorem{proposition}[theorem]{命题}
\newtheorem{definition-theorem}[theorem]{定义--定理}

\theoremstyle{boschdefinition}
\newtheorem{definition}[theorem]{定义}
\newtheorem{remark}[theorem]{注记}
\newtheorem{regel}[theorem]{法则}

% Examples use independent counter printed as (1), (2), ... per section.
\newcounter{bspctr}[section]
\renewcommand{\thebspctr}{(\arabic{bspctr})}
\newtheorem{bsp}[bspctr]{例}

% Proof environment matching Bosch's italic "Beweis." + hollow square QED.
\renewcommand{\proofname}{证明}
\renewenvironment{proof}[1][\proofname]{%
  \par\pushQED{\qed}\normalfont\topsep6pt plus 3pt\relax
  \trivlist\item[\hskip\labelsep\kaishu\bfseries #1\@addpunct{.}]\ignorespaces
}{%
  \popQED\endtrivlist\@endpefalse
}

% Preserve project's bare section-local numbering and unique hyperref anchors.
\renewcommand{\thetheorem}{\arabic{theorem}}
\renewcommand{\theHtheorem}{\theHsection.\arabic{theorem}}
\renewcommand{\theHbspctr}{\theHsection.\arabic{bspctr}}

% Exercises heading matching Bosch's bold "Aufgaben"
\newcommand{\aufgaben}{%
  \par\addvspace{12pt}%
  \noindent\textbf{习题}\par\nobreak\addvspace{4pt}%
}

% ----- Hyperref (bookmarksnumbered=true, muted blue print-friendly links) -----
\RequirePackage[
  unicode,
  bookmarksnumbered=true,
  colorlinks=true,
  linkcolor=boschlink,
  citecolor=boschlink,
  urlcolor=boschlink
]{hyperref}

% ----- Cleveref (loaded after hyperref) -----
\RequirePackage{cleveref}
\crefname{theorem}{定理}{定理}
\Crefname{theorem}{定理}{定理}
\crefname{bigtheorem}{大定理}{大定理}
\crefname{lemma}{引理}{引理}
\crefname{corollary}{推论}{推论}
\crefname{proposition}{命题}{命题}
\crefname{definition}{定义}{定义}
\crefname{definition-theorem}{定义--定理}{定义--定理}
\crefname{remark}{注记}{注记}
\crefname{regel}{法则}{法则}
\crefname{bsp}{例}{例}
\crefname{section}{节}{节}
\crefname{chapter}{章}{章}

% ----- Matter transitions ensuring running heads never leak -----
\let\bosch@oldfrontmatter\frontmatter
\renewcommand{\frontmatter}{%
  \bosch@oldfrontmatter
  \pagestyle{frontbody}%
}
\let\bosch@oldmainmatter\mainmatter
\renewcommand{\mainmatter}{%
  \bosch@oldmainmatter
  \pagestyle{boschbody}%
}
\let\bosch@oldbackmatter\backmatter
\renewcommand{\backmatter}{%
  \bosch@oldbackmatter
  \pagestyle{boschbody}%
}

% Compatibility no-ops for legacy AJbook hooks
\newcommand{\AJseccount}{}
\newcommand{\AJsubseccount}{}
\providecommand{\openbox}{\leavevmode\hbox to.77778em{\hfil\vrule\vbox to.675em{\hrule width.6em\vfil\hrule}\vrule\hfil}}
