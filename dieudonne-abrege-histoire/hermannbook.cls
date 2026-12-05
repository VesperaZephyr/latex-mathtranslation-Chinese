% ============================================================================
% hermannbook.cls
% Custom XeLaTeX document class modeled faithfully on the 1986 Hermann Paris
% edition of Jean Dieudonné (dir.), "Abrégé d'histoire des mathématiques
% 1700-1900", adapted for rigorous Chinese mathematical typesetting.
% ============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{hermannbook}[2026/12/03 v1.0 Hermann 1986 Chinese Math History Class]

% --- Class options ----------------------------------------------------------
\newif\ifhermann@openright
\hermann@openrightfalse
\DeclareOption{openright}{\hermann@openrighttrue}
\DeclareOption{openany}{\hermann@openrightfalse}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{book}}
\ProcessOptions\relax

\ifhermann@openright
  \LoadClass[10pt,twoside,openright]{book}
\else
  \LoadClass[10pt,twoside,openany]{book}
\fi

% --- Math packages & MathTime Pro 2 (Times-style math) ----------------------
\RequirePackage[fleqn]{amsmath}
\RequirePackage{mathtools}
\RequirePackage{amsthm}
\setlength{\mathindent}{1.8em}

% Lock OT1 Times/Helvetica/Courier for mtpro2 operators, digits, \mathrm, \mathbf
\edef\hermann@savedenc{\encodingdefault}
\renewcommand{\encodingdefault}{OT1}
\renewcommand{\rmdefault}{qtm}
\renewcommand{\sfdefault}{qhv}
\renewcommand{\ttdefault}{qcr}
\RequirePackage[complete,amssymbols,uprightGreek,subscriptcorrection,mtpccal,mtpscr,mtpfrak,nofontinfo]{mtpro2}
\let\encodingdefault\hermann@savedenc

% --- Fonts & XeCJK (Times-style Latin text + Fandol CJK) --------------------
\RequirePackage[no-math]{fontspec}
\RequirePackage[CJKchecksingle,CheckSingle=true,PunctStyle=plain]{xeCJK}

% Latin fonts: Times-family (TeX Gyre Termes) + Helvetica-family (TeX Gyre Heros)
\setmainfont{TeX Gyre Termes}
\setsansfont{TeX Gyre Heros}[
  Scale = 0.92,
]
\setmonofont{TeX Gyre Cursor}[
  Scale = 0.92,
]

% Chinese fonts: Fandol static OpenType (TeX Live native) + SimSun fallback
\setCJKmainfont{FandolSong-Regular.otf}[
  BoldFont   = FandolSong-Bold.otf,
  ItalicFont = FandolKai-Regular.otf,
]
\setCJKsansfont{FandolHei-Regular.otf}[
  BoldFont = FandolHei-Bold.otf,
]
\setCJKmonofont{FandolFang-Regular.otf}

\newCJKfontfamily\songti{FandolSong-Regular.otf}[BoldFont=FandolSong-Bold.otf]
\newCJKfontfamily\heiti{FandolHei-Regular.otf}[BoldFont=FandolHei-Bold.otf]
\newCJKfontfamily\kaishu{FandolKai-Regular.otf}[AutoFakeBold=2.0]
\newCJKfontfamily\fangsong{FandolFang-Regular.otf}[AutoFakeBold=2.0]
\newCJKfontfamily\fallbackhan{SimSun}[AutoFakeBold=1.5]

\xeCJKsetup{
  CJKecglue = {\hskip 0.2em plus 0.08em minus 0.05em},
  AutoFakeSlant = false,
}

% --- Base typography (matching Hermann A5 proportions: 148mm x 210mm) -------
\RequirePackage[
  paperwidth=148mm,
  paperheight=210mm,
  top=21mm,
  bottom=19mm,
  inner=19mm,
  outer=17mm,
  headheight=12pt,
  headsep=7.5mm,
  footskip=9mm,
]{geometry}

\renewcommand{\normalsize}{%
  \@setfontsize\normalsize{9.5pt}{13.8pt}%
  \abovedisplayskip 7pt \@plus 2pt \@minus 3pt
  \abovedisplayshortskip 4pt \@plus 2pt
  \belowdisplayskip \abovedisplayskip
  \belowdisplayshortskip 5pt \@plus 2pt \@minus 2pt
  \let\@listi\@listI
}
\renewcommand{\small}{%
  \@setfontsize\small{8.6pt}{12.2pt}%
}
\renewcommand{\footnotesize}{%
  \@setfontsize\footnotesize{8.0pt}{11.2pt}%
}
\renewcommand{\scriptsize}{%
  \@setfontsize\scriptsize{7.2pt}{9.5pt}%
}
\renewcommand{\large}{%
  \@setfontsize\large{11.2pt}{15pt}%
}
\renewcommand{\Large}{%
  \@setfontsize\Large{13.5pt}{18pt}%
}
\renewcommand{\LARGE}{%
  \@setfontsize\LARGE{17pt}{22pt}%
}
\renewcommand{\huge}{%
  \@setfontsize\huge{21pt}{27pt}%
}
\renewcommand{\Huge}{%
  \@setfontsize\Huge{26pt}{32pt}%
}

\normalsize
\setlength{\parindent}{1.95em}
\setlength{\parskip}{0pt plus 0.5pt}
\linespread{1.0}
\clubpenalty=4000
\widowpenalty=4000
\displaywidowpenalty=4000
\interfootnotelinepenalty=10000

% --- Core layout & graphics packages ----------------------------------------
\RequirePackage{xcolor}
\RequirePackage{graphicx}
\RequirePackage{tikz}
\usetikzlibrary{calc,arrows.meta,patterns,positioning,decorations.markings}
\RequirePackage{tikz-cd}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{multicol}
\RequirePackage{enumitem}
\RequirePackage{fancyhdr}
\RequirePackage{titlesec}
\RequirePackage{titletoc}
\RequirePackage{etoolbox}
\RequirePackage{perpage}
\RequirePackage{imakeidx}
\RequirePackage{hyperref}
\RequirePackage{bookmark}

% --- Color palette (Hermann 1986 cobalt blue & ink) -------------------------
\definecolor{HermannBlue}{RGB}{22, 92, 162}
\definecolor{HermannSym}{RGB}{214, 234, 249}
\definecolor{HermannLink}{RGB}{0, 62, 138}
\definecolor{HermannRule}{RGB}{25, 25, 25}
\definecolor{HermannMuted}{RGB}{85, 85, 85}

\hypersetup{
  colorlinks = true,
  linkcolor  = HermannLink,
  citecolor  = HermannLink,
  urlcolor   = HermannLink,
  bookmarksnumbered = false,
  bookmarksopen     = true,
  bookmarksopenlevel = 1,
  pdfstartview      = FitH,
  pdfencoding       = auto,
  unicode           = true,
}

% Bookmark hierarchy levels for custom TOC entry types
\def\toclevel@frontmatter{0}
\def\toclevel@introchap{0}
\def\toclevel@bibentry{1}
\def\toclevel@backmatter{0}

% Chinese compilation date
\newcommand{\zhdate}{\number\year 年 \number\month 月 \number\day 日}

% --- French/Bourbaki math conventions ---------------------------------------
% Hermann uses slanted <= and >=, and boldface Z, Q, R, C, P
\AtBeginDocument{%
  \let\le\leqslant
  \let\ge\geqslant
  \let\leq\leqslant
  \let\geq\geqslant
}
\newcommand{\mdlgwhtsquare}{\square}
\newcommand{\dd}{\,\mathrm{d}}
\newcommand{\cf}[2]{\dfrac{#1\kern0.14em\vert}{\vert\kern0.14em #2}}
\newcommand{\BB}[1]{\mathbf{#1}}
\newcommand{\ZZ}{\mathbf{Z}}
\newcommand{\QQ}{\mathbf{Q}}
\newcommand{\RR}{\mathbf{R}}
\newcommand{\CC}{\mathbf{C}}
\newcommand{\NN}{\mathbf{N}}
\newcommand{\PP}{\mathbf{P}}
\DeclareMathOperator{\Ker}{Ker}
\DeclareMathOperator{\Coker}{Coker}
\DeclareMathOperator{\Img}{Im}
\DeclareMathOperator{\Hom}{Hom}
\DeclareMathOperator{\End}{End}
\DeclareMathOperator{\Aut}{Aut}
\DeclareMathOperator{\Gal}{Gal}
\DeclareMathOperator{\Spec}{Spec}
\DeclareMathOperator{\ord}{ord}
\DeclareMathOperator{\tr}{tr}
\DeclareMathOperator{\rk}{rk}
\DeclareMathOperator{\sgn}{sgn}
\DeclareMathOperator{\diag}{diag}
\DeclareMathOperator{\id}{id}
\DeclareMathOperator{\card}{card}
\DeclareMathOperator{\grad}{grad}
\DeclareMathOperator{\rot}{rot}
\DeclareMathOperator{\divop}{div}
\DeclareMathOperator{\Res}{Res}

% Equation numbering per chapter: (1), (2), ...
\@addtoreset{equation}{chapter}
\renewcommand{\theequation}{\arabic{equation}}

% --- Footnote styling (short Hermann rule, per-page *, **, *** markers) -----
\renewcommand{\footnoterule}{%
  \kern -3pt
  \hrule width 0.36\textwidth height 0.45pt
  \kern 2.6pt
}
\MakePerPage{footnote}
\newcommand{\useasteriskfootnotes}{%
  \renewcommand{\thefootnote}{\ifcase\value{footnote}\or *\or **\or ***\or \dag\or \ddag\else\@arabic\c@footnote\fi}%
}
\newcommand{\usenumericfootnotes}{%
  \renewcommand{\thefootnote}{\arabic{footnote}}%
}
\useasteriskfootnotes
\newcommand{\translatornote}[1]{\footnote{[译注] #1}}
% Smart cross-reference: clickable once target chapter label exists, clean text before
\newcommand{\smartref}[2]{%
  \@ifundefined{r@#1}{#2}{\hyperref[#1]{#2}}%
}

% --- Running headers (exact Hermann 1986 style: ruleless bold sans) ---------
\newcommand{\hermann@booktitle}{数学史概略}

\fancypagestyle{hermannbody}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
  \fancyhead[LE]{\sffamily\bfseries\fontsize{7.5pt}{9pt}\selectfont\thepage}%
  \fancyhead[RE]{\sffamily\bfseries\fontsize{7.5pt}{9pt}\selectfont\hermann@booktitle: \leftmark}%
  \fancyhead[LO]{\sffamily\bfseries\fontsize{7.5pt}{9pt}\selectfont\rightmark}%
  \fancyhead[RO]{\sffamily\bfseries\fontsize{7.5pt}{9pt}\selectfont\thepage}%
}

\fancypagestyle{hermannsimple}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
  \fancyhead[LE]{\sffamily\bfseries\fontsize{7.5pt}{9pt}\selectfont\thepage}%
  \fancyhead[RE]{\sffamily\bfseries\fontsize{7.5pt}{9pt}\selectfont\leftmark}%
  \fancyhead[LO]{\sffamily\bfseries\fontsize{7.5pt}{9pt}\selectfont\leftmark}%
  \fancyhead[RO]{\sffamily\bfseries\fontsize{7.5pt}{9pt}\selectfont\thepage}%
}

\fancypagestyle{plain}{%
  \fancyhf{}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}

% Ensure blank pages from cleardoublepage are genuinely empty
\def\cleardoublepage{%
  \clearpage
  \if@twoside
    \ifodd\c@page\else
      \hbox{}\thispagestyle{empty}\newpage
      \if@twocolumn\hbox{}\newpage\fi
    \fi
  \fi
}

% --- Sectioning hierarchy (Hermann: I. bold sans, A) bold serif, KaiTi) -----
\renewcommand{\thesection}{\Roman{section}}
\renewcommand{\thesubsection}{\Alph{subsection}}

\titleformat{\section}[hang]
  {\sffamily\bfseries\fontsize{10.5pt}{14pt}\selectfont}
  {\thesection.\hspace{0.6em}}{0pt}{}
\titlespacing*{\section}{0pt}{15pt plus 3pt minus 2pt}{7pt plus 1.5pt minus 1pt}

\titleformat{\subsection}[hang]
  {\rmfamily\bfseries\fontsize{9.8pt}{13.5pt}\selectfont}
  {\thesubsection)\hspace{0.5em}}{0pt}{}
\titlespacing*{\subsection}{0pt}{11pt plus 2pt minus 1.5pt}{4.5pt plus 1pt minus 0.5pt}

\titleformat{\subsubsection}[hang]
  {\kaishu\fontsize{9.5pt}{13.5pt}\selectfont}
  {}{0pt}{}
\titlespacing*{\subsubsection}{0pt}{9pt plus 2pt minus 1pt}{3pt plus 1pt}

% Hook \sectionmark so odd-page running head shows "I. 数学家职业"
\renewcommand{\sectionmark}[1]{%
  \markright{\thesection.\ #1}%
}
\renewcommand{\subsectionmark}[1]{}

% --- Chinese chapter numeral helper -----------------------------------------
\newcommand{\hermann@zhnum}[1]{%
  \ifcase#1 零\or 一\or 二\or 三\or 四\or 五\or 六\or 七\or 八\or 九\or 十\or 十一\or 十二\else #1\fi
}

% --- Division openers -------------------------------------------------------
\newcommand{\hermann@newdiv}{%
  \ifhermann@openright\cleardoublepage\else\clearpage\fi
}

% Respect openany/openright on \frontmatter and \mainmatter
\renewcommand{\frontmatter}{%
  \hermann@newdiv
  \@mainmatterfalse
  \pagenumbering{roman}%
}
\renewcommand{\mainmatter}{%
  \hermann@newdiv
  \@mainmattertrue
  \pagenumbering{arabic}%
}

% 1. Avant-propos (前言): KaiTi body, left-aligned title + full rule
\newenvironment{avantpropos}{%
  \hermann@newdiv
  \pagestyle{plain}%
  \thispagestyle{empty}%
  \phantomsection
  \addcontentsline{toc}{frontmatter}{前言}%
  \markboth{前言}{前言}%
  \vspace*{6mm}%
  {\noindent\rmfamily\fontsize{22pt}{28pt}\selectfont 前言\par}%
  \vspace{3.5mm}%
  {\noindent\color{HermannRule}\rule{\textwidth}{0.65pt}\par}%
  \vspace{6.5mm}%
  \kaishu
}{%
  \par\clearpage
}

% 2. Introduction (导论): Roman sections, no chapter number, starts page 1
\newcommand{\hermannintro}[2]{% #1 = title (导论), #2 = author (让·迪厄多内)
  \mainmatter
  \pagestyle{hermannbody}%
  \thispagestyle{empty}%
  \setcounter{chapter}{0}%
  \setcounter{section}{0}%
  \setcounter{subsection}{0}%
  \setcounter{equation}{0}%
  \setcounter{footnote}{0}%
  \markboth{#1}{#1}%
  \phantomsection
  \addcontentsline{toc}{introchap}{\texorpdfstring{#1\hspace{0.65em}{\kaishu #2\hspace{0.3em}著}}{#1 #2 著}}%
  \vspace*{5mm}%
  {\noindent\rmfamily\fontsize{22pt}{28pt}\selectfont #1\par}%
  \vspace{2.5mm}%
  {\noindent\rmfamily\fontsize{10.5pt}{14pt}\selectfont #2\hspace{0.35em}著\par}%
  \vspace{3.5mm}%
  {\noindent\color{HermannRule}\rule{\textwidth}{0.65pt}\par}%
  \vspace{6mm}%
}

% 3. Numbered Chapter with SOMMAIRE (本章提要), exact Hermann p.27 / p.62
% Usage: \hermannchapter[label]{Title}{Author}{Sommaire body}
\newcommand{\hermannchapter}[4][]{%
  \hermann@newdiv
  \pagestyle{hermannbody}%
  \thispagestyle{empty}%
  \refstepcounter{chapter}%
  \ifstrempty{#1}{}{\label{#1}}%
  \setcounter{section}{0}%
  \setcounter{subsection}{0}%
  \setcounter{equation}{0}%
  \setcounter{footnote}{0}%
  \edef\hermann@chlabel{第\hermann@zhnum{\value{chapter}}章}%
  \markboth{\hermann@chlabel}{#2}%
  \addcontentsline{toc}{chapter}{\protect\hermann@tocchap{\hermann@chlabel}{#2}{#3}}%
  % Top-right chapter number (like CHAPITRE I)
  \vspace*{1mm}%
  {\raggedleft\rmfamily\fontsize{11.5pt}{14pt}\selectfont \hermann@chlabel\par}%
  \vspace{5mm}%
  % Left-aligned large chapter title
  {\noindent\rmfamily\fontsize{20pt}{26pt}\selectfont #2\par}%
  \vspace{2.8mm}%
  % Author line
  {\noindent\rmfamily\fontsize{10.2pt}{14pt}\selectfont #3\hspace{0.35em}著\par}%
  \vspace{3.5mm}%
  % Top rule
  {\noindent\color{HermannRule}\rule{\textwidth}{0.65pt}\par}%
  \ifstrempty{#4}{%
    \vspace{5.5mm}%
  }{%
    \vspace{4mm}%
    {\noindent\sffamily\bfseries\fontsize{8.5pt}{11pt}\selectfont 本章提要\par}%
    \vspace{2.2mm}%
    {\fontsize{8.4pt}{11.4pt}\selectfont #4\par}%
    \vspace{2.8mm}%
    {\noindent\color{HermannRule}\rule{\textwidth}{0.4pt}\par}%
    \vspace{4.5mm}%
  }%
}

% 3b. Numbered Chapter with introductory preface paragraphs BEFORE SOMMAIRE (Hermann Ch. V p.151)
% Usage: \hermannchapterpre[label]{Title}{Author}{Preface paragraphs}{Sommaire body}
\newcommand{\hermannchapterpre}[5][]{%
  \hermann@newdiv
  \pagestyle{hermannbody}%
  \thispagestyle{empty}%
  \refstepcounter{chapter}%
  \ifstrempty{#1}{}{\label{#1}}%
  \setcounter{section}{0}%
  \setcounter{subsection}{0}%
  \setcounter{equation}{0}%
  \setcounter{footnote}{0}%
  \edef\hermann@chlabel{第\hermann@zhnum{\value{chapter}}章}%
  \markboth{\hermann@chlabel}{#2}%
  \addcontentsline{toc}{chapter}{\protect\hermann@tocchap{\hermann@chlabel}{#2}{#3}}%
  \vspace*{1mm}%
  {\raggedleft\rmfamily\fontsize{11.5pt}{14pt}\selectfont \hermann@chlabel\par}%
  \vspace{5mm}%
  {\noindent\rmfamily\fontsize{20pt}{26pt}\selectfont #2\par}%
  \vspace{2.8mm}%
  {\noindent\rmfamily\fontsize{10.2pt}{14pt}\selectfont #3\hspace{0.35em}著\par}%
  \vspace{3.5mm}%
  {\noindent\color{HermannRule}\rule{\textwidth}{0.65pt}\par}%
  \vspace{4.5mm}%
  {#4\par}%
  \vspace{4.0mm}%
  {\noindent\color{HermannRule}\rule{\textwidth}{0.4pt}\par}%
  \vspace{4mm}%
  {\noindent\sffamily\bfseries\fontsize{8.5pt}{11pt}\selectfont 本章提要\par}%
  \vspace{2.2mm}%
  {\fontsize{8.4pt}{11.4pt}\selectfont #5\par}%
  \vspace{2.8mm}%
  {\noindent\color{HermannRule}\rule{\textwidth}{0.4pt}\par}%
  \vspace{4.5mm}%
}

% Sommaire list environments inside chapter openings
\newenvironment{sommaire}{%
  \begin{list}{}{%
    \setlength{\topsep}{0pt}%
    \setlength{\partopsep}{0pt}%
    \setlength{\itemsep}{0.8pt}%
    \setlength{\parsep}{0pt}%
    \setlength{\leftmargin}{2.4em}%
    \setlength{\labelwidth}{2.0em}%
    \setlength{\labelsep}{0.4em}%
  }%
}{\end{list}}
\newcommand{\somsec}[2]{\item[\hfill #1.] #2}
\newcommand{\somsub}[2]{\item[]\hspace*{1.2em}#1)\hspace{0.4em}#2}

% --- Per-chapter Bibliography -----------------------------------------------
\newcommand{\hermannbibhead}[1]{% #1 = unique label suffix e.g. intro, ch1
  \par\penalty-200\vspace{14pt plus 3pt minus 2pt}%
  \phantomsection
  \label{bibhead:#1}%
  \markright{参考文献}%
  \addcontentsline{toc}{bibentry}{参考文献}%
  {\noindent\sffamily\bfseries\fontsize{10.5pt}{14pt}\selectfont 参考文献\par}\nopagebreak
  \vspace{5pt}%
}

% Unnumbered grouped bibliography (Introduction p.17)
\newenvironment{chapbibgrouped}{%
  \begingroup
  \fontsize{8.6pt}{11.8pt}\selectfont
  \emergencystretch=1.8em
  \setlength{\parindent}{0pt}%
  \setlength{\parskip}{1.2pt}%
}{%
  \par\endgroup
}
\newcommand{\bibgroup}[1]{%
  \vspace{5pt}%
  {\noindent\kaishu\fontsize{9.0pt}{12pt}\selectfont #1\par}%
  \vspace{1.5pt}%
}
\newcommand{\bibprose}[1]{%
  \vspace{2pt}%
  {\parindent=1.5em\noindent\hspace*{1.5em}#1\par}%
  \vspace{1.5pt}%
}
\newcommand{\bibplainitem}[2][]{% [opt label key]{text}
  \ifstrempty{#1}{}{\phantomsection\label{bib:#1}}%
  \hangindent=1.4em\hangafter=1\noindent #2\par
}

% Numbered / alphanumeric chapter bibliography ([1], [2], ..., [D])
\newenvironment{chapbib}[1][3.1em]{%
  \begingroup
  \fontsize{8.6pt}{11.8pt}\selectfont
  \emergencystretch=3.5em
  \begin{list}{}{%
    \setlength{\topsep}{2pt}%
    \setlength{\partopsep}{0pt}%
    \setlength{\itemsep}{1.5pt}%
    \setlength{\parsep}{0pt}%
    \setlength{\leftmargin}{#1}%
    \setlength{\labelwidth}{\dimexpr#1-0.4em\relax}%
    \setlength{\labelsep}{0.4em}%
  }%
}{%
  \end{list}\endgroup
}
\newcommand{\bibrefitem}[3]{% {key}{displayed tag e.g. [1]}{text}
  \item[\hfill {#2}]\phantomsection\label{bib:#1}#3%
}

% Clickable citation helper
\newcommand{\chcite}[2]{\hyperref[bib:#1]{#2}}

% --- Table of Contents (exact Hermann p.4-7 layout) -------------------------
\newcommand{\hermann@tocchap}[3]{%
  \texorpdfstring{%
    {\fontsize{8pt}{10pt}\selectfont #1}\\[1.5pt]%
    #2\hspace{0.55em}{\kaishu #3\hspace{0.3em}著}%
  }{#1\ #2}%
}

\contentsuse{frontmatter}{toc}
\contentsuse{introchap}{toc}
\contentsuse{bibentry}{toc}
\contentsuse{backmatter}{toc}

\titlecontents{frontmatter}[0em]
  {\addvspace{4pt}\kaishu\fontsize{9.5pt}{13pt}\selectfont}
  {}
  {}
  {\titlerule*[0.45em]{.}\contentspage}

\titlecontents{introchap}[0em]
  {\addvspace{9pt}\rmfamily\fontsize{9.5pt}{13pt}\selectfont}
  {}
  {}
  {\titlerule*[0.45em]{.}\contentspage}

\titlecontents{chapter}[0em]
  {\addvspace{9.5pt}\rmfamily\fontsize{9.5pt}{13.5pt}\selectfont}
  {}
  {}
  {\titlerule*[0.45em]{.}\contentspage}

\titlecontents{section}[3.0em]
  {\addvspace{0.8pt}\rmfamily\fontsize{9.0pt}{12.5pt}\selectfont}
  {\contentslabel[\hfill\thecontentslabel.\hspace{0.4em}]{2.6em}}
  {\hspace*{-2.6em}}
  {\titlerule*[0.45em]{.}\contentspage}

\titlecontents{bibentry}[3.0em]
  {\addvspace{0.8pt}\kaishu\fontsize{9.0pt}{12.5pt}\selectfont}
  {}
  {}
  {\titlerule*[0.45em]{.}\contentspage}

\titlecontents{backmatter}[0em]
  {\addvspace{7pt}\rmfamily\fontsize{9.5pt}{13pt}\selectfont}
  {}
  {}
  {\titlerule*[0.45em]{.}\contentspage}

\setcounter{tocdepth}{1}

\newcommand{\makehermanntoc}{%
  \hermann@newdiv
  \pagestyle{plain}%
  \thispagestyle{empty}%
  \phantomsection
  \pdfbookmark[0]{目录}{toc}%
  \vspace*{5mm}%
  {\noindent\rmfamily\fontsize{22pt}{28pt}\selectfont 目录\par}%
  \vspace{8mm}%
  \@starttoc{toc}%
  \clearpage
}

% --- Historical Biographical Index & Terminology Index ----------------------
\newcommand{\hermannhistindex}{%
  \hermann@newdiv
  \pagestyle{hermannsimple}%
  \thispagestyle{empty}%
  \markboth{历史人物索引}{历史人物索引}%
  \phantomsection
  \label{back:histindex}%
  \addcontentsline{toc}{backmatter}{历史人物索引}%
  \vspace*{5mm}%
  {\noindent\rmfamily\fontsize{22pt}{28pt}\selectfont 历史人物索引\par}%
  \vspace{3.5mm}%
  {\noindent\color{HermannRule}\rule{\textwidth}{0.65pt}\par}%
  \vspace{6mm}%
}

\newcommand{\histentry}[4]{% {Chinese + Original Name}{dates}{bio text}{source code}
  \filbreak
  \noindent{\bfseries #1} (#2)\par\nopagebreak
  {\leftskip=1.6em\noindent #3\ifstrempty{#4}{}{ #4}\par}%
  \vspace{2.2pt}%
}

\newcommand{\idxpg}[1]{\hyperlink{page.#1}{#1}}

\newcommand{\hermanntermindex}{%
  \hermann@newdiv
  \pagestyle{hermannsimple}%
  \thispagestyle{empty}%
  \markboth{术语索引}{术语索引}%
  \phantomsection
  \label{back:termindex}%
  \addcontentsline{toc}{backmatter}{术语索引}%
  \vspace*{5mm}%
  {\noindent\rmfamily\fontsize{22pt}{28pt}\selectfont 术语索引\par}%
  \vspace{6mm}%
}

% --- Quotation & Theorem-like environments ----------------------------------
\newenvironment{hermannquote}{%
  \begin{list}{}{%
    \setlength{\leftmargin}{1.8em}%
    \setlength{\rightmargin}{1.0em}%
    \setlength{\topsep}{4.5pt}%
    \setlength{\parsep}{0pt}%
  }\item\relax\kaishu\fontsize{9.0pt}{13pt}\selectfont
}{\end{list}}

\newtheoremstyle{hermannthm}%
  {6pt}{6pt}{\kaishu}{1.95em}{\bfseries}{.}{0.5em}{}
\theoremstyle{hermannthm}
\newtheorem{theorem}{定理}[chapter]
\newtheorem{proposition}[theorem]{命题}
\newtheorem{lemma}[theorem]{引理}
\newtheorem{corollary}[theorem]{推论}

% --- Hermann Vector Publisher Emblem (H inside semicircle bowl) -------------
\newcommand{\hermannemblem}[2][1.0]{% [scale]{color}
  \begin{tikzpicture}[scale=#1, line cap=butt, line join=miter, #2]
    % Outer semicircle bowl + flat top bar
    \draw[line width=1.15pt] (-0.92, 0.05) -- (0.92, 0.05)
      arc[start angle=0, end angle=-180, radius=0.92] -- cycle;
    % Inner semicircle cutout
    \draw[line width=0.95pt] (-0.70, -0.10) -- (0.70, -0.10)
      arc[start angle=0, end angle=-180, radius=0.70] -- cycle;
    % Vertical bars of H rising above the bowl
    \fill[white] (-0.28, -0.62) rectangle (-0.07, 0.62);
    \fill[white] ( 0.07, -0.62) rectangle ( 0.28, 0.62);
    \draw[line width=1.05pt] (-0.28, -0.62) rectangle (-0.07, 0.62);
    \draw[line width=1.05pt] ( 0.07, -0.62) rectangle ( 0.28, 0.62);
    % Crossbar of H
    \fill[white] (-0.07, -0.11) rectangle (0.07, 0.06);
    \draw[line width=1.05pt] (-0.07, 0.06) -- (0.07, 0.06);
    \draw[line width=1.05pt] (-0.07, -0.11) -- (0.07, -0.11);
  \end{tikzpicture}%
}

% Solid silhouette Hermann emblem for blue cover
\newcommand{\hermannemblemsolid}[2][1.0]{% [scale]{color}
  \begin{tikzpicture}[scale=#1, #2]
    \draw[line width=2.2pt] (-0.82, 0.02) -- (0.82, 0.02)
      arc[start angle=0, end angle=-180, radius=0.82] -- cycle;
    \fill (-0.24, -0.58) rectangle (-0.06, 0.56);
    \fill ( 0.06, -0.58) rectangle ( 0.24, 0.56);
    \fill (-0.12, -0.06) rectangle ( 0.12, 0.10);
  \end{tikzpicture}%
}

% --- Cover Page (exact Hermann 1986 cobalt-blue symbol grid in native TikZ) -
\newcommand{\makehermanncover}{%
  \hypersetup{pageanchor=false}%
  \begin{titlepage}%
  \thispagestyle{empty}%
  \begin{tikzpicture}[remember picture, overlay]
    % Full-bleed Hermann Blue background
    \fill[HermannBlue] (current page.south west) rectangle (current page.north east);

    % Subtle spine shadow on left edge (evoking classic Hermann paperback)
    \shade[left color=HermannBlue!78!black, right color=HermannBlue]
      (current page.south west) rectangle ($(current page.north west)+(7mm,0)$);

    % Mathematical symbol lattice (12 cols x 18 rows, faithful to original p.1)
    \pgfmathsetmacro{\dx}{11.8}% mm
    \pgfmathsetmacro{\dy}{11.15}% mm
    \foreach \r/\symrow in {
       0/{{\pi},{\surd},{\alpha},{\omega},{\infty},{\varphi},{\pi},{\surd},{\alpha},{\omega},{\infty},{\varphi}},
       1/{{\exists},{\varepsilon},{\int},{\nabla},{\Sigma},{\delta},{\exists},{\varepsilon},{\int},{\nabla},{\Sigma},{\delta}},
       2/{{\varphi},{\infty},{\chi},{\alpha},{\surd},{\pi},{\varphi},{\infty},{\chi},{\alpha},{\surd},{\pi}},
       3/{{\delta},{},{},{},{},{},{},{},{},{},{},{\exists}},
       4/{{\surd},{},{},{},{},{},{},{},{},{},{},{\pi}},
       5/{{\varepsilon},{\int},{\exists},{\delta},{\nabla},{\Sigma},{\varepsilon},{\int},{\exists},{\delta},{\nabla},{\Sigma}},
       6/{{\alpha},{\omega},{\infty},{\surd},{\pi},{\varphi},{\alpha},{\omega},{\infty},{\surd},{\pi},{\varphi}},
       7/{{\nabla},{\exists},{\in},{},{},{},{},{},{},{},{},{\int}},
       8/{{\infty},{\pi},{\varphi},{\aleph},{\alpha},{\surd},{\infty},{\pi},{\varphi},{\aleph},{\alpha},{\surd}},
       9/{{\pi},{\surd},{\alpha},{\omega},{\infty},{\varphi},{\pi},{\surd},{\alpha},{\omega},{\infty},{\varphi}},
      10/{{\exists},{\varepsilon},{\int},{\nabla},{\Sigma},{\delta},{\exists},{\varepsilon},{\int},{\nabla},{\Sigma},{\delta}},
      11/{{\varphi},{\infty},{\chi},{\alpha},{\surd},{\pi},{\varphi},{\infty},{\chi},{\alpha},{\surd},{\pi}},
      12/{{\delta},{\Sigma},{\nabla},{\int},{\in},{\exists},{\delta},{\Sigma},{\nabla},{\int},{\in},{\exists}},
      13/{{\surd},{\aleph},{\omega},{\infty},{\chi},{\pi},{\surd},{\aleph},{\omega},{\infty},{\chi},{\pi}},
      14/{{\varepsilon},{\int},{\exists},{\delta},{\nabla},{\Sigma},{\varepsilon},{\int},{\exists},{\delta},{\nabla},{\Sigma}},
      15/{{\alpha},{},{},{},{},{},{\alpha},{\omega},{\infty},{\surd},{},{\varphi}},
      16/{{\nabla},{\exists},{\in},{\delta},{\Sigma},{\int},{\nabla},{\exists},{\in},{\delta},{\Sigma},{\int}},
      17/{{\infty},{\pi},{\varphi},{\aleph},{\alpha},{\surd},{\infty},{\pi},{\varphi},{\aleph},{\alpha},{\surd}}%
    }{%
      \foreach \s [count=\c from 0] in \symrow {%
        \ifstrempty{\s}{}{%
          \node[text=HermannSym, opacity=0.92, font=\fontsize{16.5pt}{16.5pt}\selectfont]
            at ($(current page.north west) + (9.2mm + \c*\dx mm, -6.5mm - \r*\dy mm)$) {$\s$};
        }%
      }%
    }%

    % Row 3-4: Title block in bold black (exact position of original cover)
    \node[anchor=west, text=black, font=\rmfamily\bfseries\fontsize{13.5pt}{15pt}\selectfont]
      at ($(current page.north west) + (15.5mm, -6.5mm - 3*\dy mm)$)
      {ABRÉGÉ D'HISTOIRE DES MATHÉMATIQUES};

    \node[anchor=west, text=black, font=\heiti\bfseries\fontsize{25pt}{27pt}\selectfont]
      at ($(current page.north west) + (15.5mm, -6.5mm - 4*\dy mm)$)
      {数学史概略\hspace{0.35em}{\rmfamily\bfseries\fontsize{18pt}{20pt}\selectfont 1700--1900}};

    % Row 7: Editor name in bold black
    \node[anchor=west, text=black, font=\heiti\bfseries\fontsize{15.5pt}{18pt}\selectfont]
      at ($(current page.north west) + (38.8mm, -6.5mm - 7*\dy mm)$)
      {让·迪厄多内\hspace{0.25em}主编\hspace{0.45em}{\rmfamily\bfseries\fontsize{11pt}{13pt}\selectfont JEAN DIEUDONNÉ}};

    % Row 15: HERMANN + emblem
    \node[anchor=west, text=black, font=\rmfamily\bfseries\fontsize{17pt}{18pt}\selectfont]
      at ($(current page.north west) + (15.5mm, -6.5mm - 15*\dy mm)$)
      {HERMANN};

    \node[anchor=center]
      at ($(current page.north west) + (9.2mm + 10*\dx mm, -6.5mm - 15*\dy mm)$)
      {\hermannemblemsolid[0.36]{black}};

    % Subtle compilation date in clean bottom cobalt margin (zero overlap)
    \node[anchor=south east, text=HermannSym, opacity=0.82, font=\sffamily\fontsize{6.8pt}{8pt}\selectfont]
      at ($(current page.south east) + (-5.5mm, 3.2mm)$)
      {中文译本 \textperiodcentered\ 编译日期: \zhdate};
  \end{tikzpicture}%
  \end{titlepage}%
  \clearpage
  \hypersetup{pageanchor=true}%
}

% --- Title Page & Copyright Verso (exact Hermann p.2-3 layout) --------------
\newcommand{\makehermanntitle}{%
  \frontmatter
  \pagestyle{empty}%
  \thispagestyle{empty}%
  \phantomsection
  \pdfbookmark[0]{扉页}{titlepage}%
  \vspace*{4mm}%
  {\noindent\rmfamily\fontsize{13.5pt}{17pt}\selectfont 让·迪厄多内 (JEAN DIEUDONNÉ),\hspace{0.35em}{\fontsize{9.5pt}{12pt}\selectfont 法兰西学会院士}\par}%
  \vspace{1.2mm}%
  {\noindent\sffamily\fontsize{7.5pt}{10pt}\selectfont 主\hspace{0.5em}编\hspace{0.8em}DIRECTEUR DE LA PUBLICATION\par}%
  \vspace{11mm}%
  {\noindent\rmfamily\fontsize{25pt}{31pt}\selectfont 数学史概略\par}%
  \vspace{2.5mm}%
  {\noindent\rmfamily\fontsize{18pt}{23pt}\selectfont 1700--1900\par}%
  \vspace{3.5mm}%
  {\noindent\rmfamily\itshape\fontsize{11.5pt}{15pt}\selectfont Abrégé d'histoire des mathématiques 1700--1900\par}%
  \vspace{10mm}%
  {\noindent\color{HermannRule}\rule{\textwidth}{0.55pt}\par}%
  \vspace{3.5mm}%
  {\noindent\kaishu\fontsize{10pt}{14pt}\selectfont 新版, 经修订与增补 (1986 年法文版中译本)\par}%
  {\noindent\rmfamily\itshape\fontsize{9pt}{12pt}\selectfont Nouvelle édition, modifiée et mise à jour\par}%
  \vspace{3mm}%
  {\noindent\color{HermannRule}\rule{\textwidth}{0.55pt}\par}%
  \vspace{11mm}%
  {\noindent\sffamily\fontsize{7.5pt}{10pt}\selectfont 合\hspace{0.4em}著\hspace{0.4em}者\hspace{0.8em}AVEC LA COLLABORATION DE\par}%
  \vspace{2.5mm}%
  {\noindent\rmfamily\fontsize{9.5pt}{14.5pt}\selectfont
    Pierre Dugac, W. J. 与 F. Ellison, Jean Guérindon,\\
    Marcel Guillaume, Guy Hirsch, Christian Houzel,\\
    Paulette Libermann, Michel Loève, Jean-Luc Verley\par}%
  \vfill
  \noindent
  \begin{minipage}[b]{0.55\textwidth}
    {\rmfamily\fontsize{14pt}{16pt}\selectfont HERMANN}\\[2pt]
    {\fontsize{8pt}{10pt}\selectfont\color{HermannMuted} 巴黎 \textperiodcentered\ 1986}
  \end{minipage}\hfill
  \begin{minipage}[b]{0.35\textwidth}
    \raggedleft\hermannemblem[0.62]{HermannRule}
  \end{minipage}%
  \vspace*{4mm}%
  \clearpage
  % Copyright verso (exact Hermann p.3 bottom-aligned layout)
  \thispagestyle{empty}%
  \vspace*{\fill}%
  {\noindent\kaishu\fontsize{8.8pt}{13pt}\selectfont 原书版本信息\par}%
  \vspace{2mm}%
  {\noindent\rmfamily\fontsize{8.5pt}{12.5pt}\selectfont
    \textit{Nouvelle édition 1986}\\[3pt]
    \textbf{ISBN 2 7056 6024 0}\\[3pt]
    \textcopyright\ 1978, Hermann, 293 rue Lecourbe, 75015 Paris\\[3pt]
    Tous droits de reproduction, même fragmentaire, sous quelque forme que ce soit,
    y compris photographie, microfilm, bande magnétique, disque ou autre, réservés
    pour tous pays.\par}%
  \vspace{6mm}%
  {\noindent\color{HermannRule}\rule{0.4\textwidth}{0.4pt}\par}%
  \vspace{3mm}%
  {\noindent\fontsize{8.2pt}{12pt}\selectfont
    中译本说明: 本译本依据 Hermann 出版社 1986 年修订增补单卷本
    \textit{Abrégé d'histoire des mathématiques 1700--1900} (ISBN 2 7056 6024 0)
    忠实译出, 版式仿原书设计. 文中保留法文原书结构, 章节提要, 脚注与分章参考文献,
    并将内部章节, 公式与文献引用转为可点击交叉引用. 译稿编译日期: \zhdate.\par}%
  \vspace*{5mm}%
  \clearpage
}

\endinput
