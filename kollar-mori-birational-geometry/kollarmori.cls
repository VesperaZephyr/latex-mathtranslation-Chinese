\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{kollarmori}[2026/12/29 Kollár-Mori Birational Geometry Chinese edition (CUP CTM 134 style)]

\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

\LoadClass[UTF8,scheme=plain,fontset=none,twoside,openany,10pt]{ctexbook}

% --- Page geometry: exact 6 x 9 in (152.4 x 228.6 mm) Cambridge Tracts in Mathematics 134 ---
\RequirePackage{geometry}
\geometry{
  paperwidth=152.4mm,
  paperheight=228.6mm,
  inner=21.0mm,
  outer=21.6mm,
  top=23.5mm,
  bottom=23.0mm,
  headheight=13pt,
  headsep=5.0mm,
  footskip=9.5mm
}

% --- Core math & typesetting packages ---
\RequirePackage{amsmath,amssymb,amsthm,mathtools,mathrsfs}
\RequirePackage{booktabs,array,enumitem,graphicx,xcolor,multicol}
\RequirePackage{tikz,tikz-cd}
\usetikzlibrary{arrows.meta,positioning,calc,decorations.pathmorphing}
\RequirePackage{fancyhdr}
\RequirePackage{tocloft}
\RequirePackage{makeidx}
\RequirePackage{needspace}
\RequirePackage{microtype}
\RequirePackage{url}

% --- Fonts: Latin Modern (matching CUP Computer Modern) + Fandol static OTF (zero VF quirks) ---
\setmainfont{Latin Modern Roman}
\setsansfont{Latin Modern Sans}
\setmonofont{Latin Modern Mono}

\setCJKmainfont{FandolSong-Regular.otf}[
  BoldFont = FandolSong-Bold.otf,
  ItalicFont = FandolKai-Regular.otf,
  BoldItalicFont = FandolSong-Bold.otf
]
\setCJKsansfont{FandolHei-Regular.otf}[
  BoldFont = FandolHei-Bold.otf
]
\setCJKmonofont{FandolFang-Regular.otf}

% Dedicated upright CJK-only KaiTi / Song / Hei families (never trigger \itshape!)
\newCJKfontfamily\kaishu{FandolKai-Regular.otf}[AutoFakeBold=1.5]
\newCJKfontfamily\songti{FandolSong-Regular.otf}[BoldFont=FandolSong-Bold.otf]
\newCJKfontfamily\heiti{FandolHei-Regular.otf}[BoldFont=FandolHei-Bold.otf]
\newCJKfontfamily\fangsong{FandolFang-Regular.otf}

% Fallback macro if any rare CJK glyph is absent in FandolKai
\xeCJKsetup{AutoFakeSlant=false}

% --- Body rhythm (CUP 1998: 10pt body, ~13pt English leading -> ~14.4pt Chinese leading) ---
\linespread{1.20}\selectfont
\setlength{\parindent}{2em}
\setlength{\parskip}{0pt}
\allowdisplaybreaks[2]
\raggedbottom
\emergencystretch=1.2em

% --- Subtle classic hyperlink colors ---
\definecolor{kmlink}{rgb}{0.07,0.22,0.50}
\definecolor{kmcite}{rgb}{0.52,0.12,0.12}
\RequirePackage[
  unicode,
  colorlinks=true,
  linkcolor=kmlink,
  citecolor=kmcite,
  urlcolor=kmlink,
  hyperfootnotes=false,
  pdfencoding=auto,
  psdextra,
  bookmarksnumbered=true,
  bookmarksopen=true,
  bookmarksopenlevel=1
]{hyperref}

% --- Separate footnote apparatus: original author footnotes (dagger/symbols) vs translator footnotes ([译N]) ---
\RequirePackage[ruled]{manyfoot}
\renewcommand{\thefootnote}{%
  \ifcase\value{footnote}\or\textdagger\or\textdaggerdbl\or\S\or\P\or\textbar\or**\or\textdagger\textdagger\or\textdaggerdbl\textdaggerdbl\else\arabic{footnote}\fi}
\DeclareNewFootnote{T}
\@addtoreset{footnoteT}{chapter}
\renewcommand{\thefootnoteT}{[译\arabic{footnoteT}]}
\newcommand{\transnote}[1]{\footnoteT{\normalfont\fontsize{8pt}{10.5pt}\selectfont 译注: #1}}

% --- Headings: measured from 240 dpi CUP 1998 originals ---
% Chapter opening: centered bold numeral (~17pt) above centered regular title (~16.5pt),
% no "Chapter" word, ~42mm whitespace before first body paragraph.
\ctexset{
  chapter = {
    name = {,},
    number = \arabic{chapter},
    format = \centering\fontsize{16.5pt}{21pt}\selectfont\mdseries,
    nameformat = \fontsize{17pt}{20pt}\selectfont\bfseries,
    numberformat = \fontsize{17pt}{20pt}\selectfont\bfseries,
    aftername = \par\vspace{4.0mm},
    titleformat = \fontsize{16.5pt}{21pt}\selectfont\mdseries,
    beforeskip = -5mm,
    afterskip = 38mm,
    fixskip = true,
    pagestyle = plain
  },
  section = {
    number = \thechapter.\arabic{section},
    format = \centering\fontsize{11.5pt}{15.5pt}\selectfont\bfseries,
    aftername = \hspace{0.55em},
    beforeskip = 16pt plus 4pt minus 2pt,
    afterskip = 9pt plus 2pt minus 2pt,
    fixskip = true
  },
  subsection = {
    number = \thesection.\arabic{subsection},
    format = \raggedright\fontsize{10.5pt}{14pt}\selectfont\bfseries,
    aftername = \hspace{0.5em},
    beforeskip = 12pt plus 3pt minus 2pt,
    afterskip = 5pt plus 2pt minus 1pt,
    fixskip = true
  }
}

% Helper for TOC-visible frontmatter headings using upright KaiTi (not slanted punctuation)
\newcommand{\frontchapter}[1]{%
  \clearpage
  \thispagestyle{plain}%
  \phantomsection
  \addcontentsline{toc}{chapter}{\texorpdfstring{{\kaishu #1}}{#1}}%
  \markboth{#1}{#1}%
  \vspace*{3.5mm}%
  {\centering\fontsize{16.5pt}{21pt}\selectfont\mdseries #1\par}%
  \vspace{34mm}%
}

\newcommand{\kmintro}[1]{%
  \clearpage
  \thispagestyle{plain}%
  \setcounter{chapter}{0}%
  \setcounter{section}{0}%
  \setcounter{kmitem}{0}%
  \setcounter{equation}{0}%
  \phantomsection
  \addcontentsline{toc}{chapter}{\texorpdfstring{{\kaishu #1}}{#1}}%
  \markboth{#1}{#1}%
  \vspace*{3.5mm}%
  {\centering\fontsize{16.5pt}{21pt}\selectfont\mdseries #1\par}%
  \vspace{34mm}%
}

% --- Running headers and footers (exact CUP style: no rules) ---
\renewcommand{\chaptermark}[1]{\markboth{#1}{}}
\renewcommand{\sectionmark}[1]{\markright{\thesection\hspace{0.55em}#1}}
\fancypagestyle{body}{%
  \fancyhf{}%
  \fancyhead[LE]{\fontsize{9.5pt}{12pt}\selectfont\thepage}%
  \fancyhead[CE]{\fontsize{9pt}{12pt}\selectfont\kaishu\nouppercase{\leftmark}}%
  \fancyhead[CO]{\fontsize{9pt}{12pt}\selectfont\kaishu\nouppercase{\rightmark}}%
  \fancyhead[RO]{\fontsize{9.5pt}{12pt}\selectfont\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[C]{\fontsize{9.5pt}{12pt}\selectfont\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}%
}
\pagestyle{body}

% --- Table of Contents (exact CUP style: no leader dots, bold chapters, regular sections) ---
\renewcommand{\contentsname}{目录}
\renewcommand{\cfttoctitlefont}{\hfill\fontsize{17pt}{21pt}\selectfont\mdseries}
\renewcommand{\cftaftertoctitle}{\hfill\vspace{22mm}}
\renewcommand{\cftbeforetoctitleskip}{3.5mm}
\renewcommand{\cftaftertoctitleskip}{0mm}
\renewcommand{\cftchapfont}{\bfseries\fontsize{9.8pt}{13pt}\selectfont}
\renewcommand{\cftchappagefont}{\bfseries\fontsize{9.8pt}{13pt}\selectfont}
\renewcommand{\cftchapleader}{\hfill}
\renewcommand{\cftbeforechapskip}{5.5pt}
\renewcommand{\cftchapnumwidth}{1.8em}
\renewcommand{\cftsecfont}{\mdseries\fontsize{9.5pt}{12.5pt}\selectfont}
\renewcommand{\cftsecpagefont}{\mdseries\fontsize{9.5pt}{12.5pt}\selectfont}
\renewcommand{\cftsecleader}{\hfill}
\renewcommand{\cftsecindent}{0em}
\renewcommand{\cftsecnumwidth}{1.8em}
\renewcommand{\cftbeforesecskip}{1.2pt}
\tocloftpagestyle{plain}
% Ensure TOC continuation page gets correct running header
\AtBeginDocument{\addtocontents{toc}{\protect\markboth{目录}{目录}}}

% --- Dual chapter-scoped counters (verified from original PDF pp. 24, 41, 94, 164) ---
\newcounter{kmitem}[chapter]
\renewcommand{\thekmitem}{\thechapter.\arabic{kmitem}}
\renewcommand{\theHkmitem}{\theHchapter.\arabic{kmitem}}

\numberwithin{equation}{chapter}
\renewcommand{\theequation}{\thechapter.\arabic{equation}}
\renewcommand{\theHequation}{\theHchapter.\arabic{equation}}

% --- Theorem styles: ALWAYS upright CJK-only \normalfont\kaishu (NEVER \itshape!) ---
\newtheoremstyle{kmstatement}
  {7pt plus 2pt minus 1pt}
  {7pt plus 2pt minus 1pt}
  {\normalfont\kaishu}
  {}
  {\bfseries}
  {.}
  {0.5em}
  {\thmname{#1}\thmnumber{ #2}\thmnote{ (#3)}}

\newtheoremstyle{kmplain}
  {7pt plus 2pt minus 1pt}
  {7pt plus 2pt minus 1pt}
  {\normalfont}
  {}
  {\bfseries}
  {.}
  {0.5em}
  {\thmname{#1}\thmnumber{ #2}\thmnote{ (#3)}}

\theoremstyle{kmstatement}
\newtheorem{theorem}[kmitem]{定理}
\newtheorem{proposition}[kmitem]{命题}
\newtheorem{lemma}[kmitem]{引理}
\newtheorem{corollary}[kmitem]{推论}
\newtheorem{claim}[kmitem]{断言}
\newtheorem{conjecture}[kmitem]{猜想}
\newtheorem{principle}[kmitem]{原理}

\theoremstyle{kmplain}
\newtheorem{definition}[kmitem]{定义}
\newtheorem{remark}[kmitem]{注}
\newtheorem{example}[kmitem]{例}
\newtheorem{notation}[kmitem]{记号}
\newtheorem{question}[kmitem]{问题}
\newtheorem{observation}[kmitem]{观察}
\newtheorem{convention}[kmitem]{约定}
\newtheorem{setup}[kmitem]{设定}
\newtheorem{summary}[kmitem]{小结}
\newtheorem{remarks}[kmitem]{注}
\newtheorem{examples}[kmitem]{例}
\newtheorem{exercise}[kmitem]{习题}
\newtheorem{warning}[kmitem]{注意}
\newtheorem{stepenv}[kmitem]{步骤}
\newtheorem*{claim*}{断言}
\newtheorem*{remark*}{注}
\newtheorem*{definition*}{定义}
\newtheorem*{example*}{例}
\newtheorem*{notation*}{记号}

% Un-typed numbered paragraph matching CUP "1.1.", "1.12.", "1.39 (Proof of (1.18))."
\newenvironment{kmpara}[1][]{%
  \par\addvspace{7pt plus 2pt minus 1pt}%
  \refstepcounter{kmitem}%
  \noindent\textbf{\thekmitem\if\relax\detokenize{#1}\relax.\else\ (#1).\fi}\hspace{0.5em}%
  \ignorespaces
}{%
  \par\addvspace{5pt plus 2pt minus 1pt}%
}

% Citation tag immediately after theorem head (CUP sets [Mor82] in italic, upright brackets optional)
\newcommand{\kmcite}[1]{{\kaishu #1}\hspace{0.4em}}

% Proof environment matching CUP "Proof:" (upright, not bold) ending with hollow square
\renewcommand{\proofname}{证明}
\renewcommand{\qedsymbol}{$\square$}
\renewenvironment{proof}[1][\proofname]{%
  \par\pushQED{\qed}%
  \normalfont\topsep6\p@\@plus6\p@\relax
  \trivlist
  \item[\hskip\labelsep\normalfont #1:]\ignorespaces
}{%
  \popQED\endtrivlist\@endpefalse
}

% Proof of a numbered result: "Proof of (5.10)."
\newenvironment{proofof}[1]{%
  \par\pushQED{\qed}%
  \normalfont\topsep6\p@\@plus6\p@\relax
  \trivlist
  \item[\hskip\labelsep\normalfont #1 的证明:]\ignorespaces
}{%
  \popQED\endtrivlist\@endpefalse
}

% Step marker inside proofs (upright punctuation next to KaiTi!)
\newcommand{\kmstep}[1]{\par\addvspace{2pt}\noindent{\kaishu 步骤~#1.}\hspace{0.4em}\ignorespaces}
\newcommand{\kmstepinline}[1]{{\kaishu 步骤~#1.}\hspace{0.4em}\ignorespaces}

% Itemize / Enumerate compact CUP style matching (1), (2), (3)
\setlist[enumerate]{
  label=(\arabic*),
  leftmargin=2.4em,
  itemsep=1.5pt,
  topsep=4pt,
  parsep=0pt,
  partopsep=0pt
}
\setlist[itemize]{
  leftmargin=2.0em,
  itemsep=1.5pt,
  topsep=4pt,
  parsep=0pt,
  partopsep=0pt
}

% --- Bibliography styling (exact CUP compact hanging [Key]) ---
\renewenvironment{thebibliography}[1]{%
  \clearpage
  \thispagestyle{plain}%
  \phantomsection
  \addcontentsline{toc}{chapter}{\texorpdfstring{{\kaishu 参考文献}}{参考文献}}%
  \markboth{参考文献}{参考文献}%
  \vspace*{3.5mm}%
  {\centering\fontsize{16.5pt}{21pt}\selectfont\mdseries 参考文献\par}%
  \vspace{28mm}%
  \fontsize{8.8pt}{10.8pt}\selectfont
  \list{\@biblabel{\@arabic\c@enumiv}}{%
    \setlength{\labelwidth}{0pt}%
    \setlength{\labelsep}{0.45em}%
    \setlength{\leftmargin}{1.8em}%
    \setlength{\itemindent}{-1.8em}%
    \itemsep=1.8pt plus 0.4pt
    \parsep=0pt
    \@openbib@code
    \usecounter{enumiv}%
    \let\p@enumiv\@empty
    \renewcommand\theenumiv{\@arabic\c@enumiv}%
  }%
  \sloppy\clubpenalty4000\widowpenalty4000\sfcode`\.\@m
}{%
  \def\@noitemerr{\@latex@warning{Empty `thebibliography' environment}}%
  \endlist
}

% --- Index styling (exact CUP 2-column compact 8.5pt/9.8pt) ---
\makeindex
\renewcommand{\indexname}{索引}
\renewenvironment{theindex}{%
  \clearpage
  \thispagestyle{plain}%
  \phantomsection
  \addcontentsline{toc}{chapter}{\texorpdfstring{{\kaishu 索引}}{索引}}%
  \markboth{索引}{索引}%
  \vspace*{3.5mm}%
  {\centering\fontsize{16.5pt}{21pt}\selectfont\mdseries 索引\par}%
  \vspace{28mm}%
  \begin{multicols}{2}%
  \fontsize{8.0pt}{9.6pt}\selectfont
  \setlength{\parindent}{0pt}%
  \setlength{\parskip}{0pt plus 0.3pt}%
  \let\item\@idxitem
  \raggedright
}{%
  \end{multicols}%
}
\renewcommand{\@idxitem}{\par\hangindent 1.2em}
\renewcommand{\subitem}{\par\hspace*{0.9em}\hangindent 1.8em}
\renewcommand{\subsubitem}{\par\hspace*{1.8em}\hangindent 2.4em}
\renewcommand{\indexspace}{\par\vskip 6pt plus 2pt minus 1pt}

% --- Reusable algebraic geometry / MMP math macros ---
\newcommand{\PP}{\mathbb{P}}
\newcommand{\AAsp}{\mathbb{A}}
\newcommand{\CC}{\mathbb{C}}
\newcommand{\QQ}{\mathbb{Q}}
\newcommand{\RR}{\mathbb{R}}
\newcommand{\ZZ}{\mathbb{Z}}
\newcommand{\NN}{\mathbb{N}}
\newcommand{\FF}{\mathbb{F}}
\newcommand{\GG}{\mathbb{G}}
\newcommand{\HH}{\mathbb{H}}
\newcommand{\OO}{\mathcal{O}}
\newcommand{\sA}{\mathcal{A}}
\newcommand{\sB}{\mathcal{B}}
\newcommand{\sC}{\mathcal{C}}
\newcommand{\sD}{\mathcal{D}}
\newcommand{\sE}{\mathcal{E}}
\newcommand{\sF}{\mathcal{F}}
\newcommand{\sG}{\mathcal{G}}
\newcommand{\sH}{\mathcal{H}}
\newcommand{\sI}{\mathcal{I}}
\newcommand{\sJ}{\mathcal{J}}
\newcommand{\sK}{\mathcal{K}}
\newcommand{\sL}{\mathcal{L}}
\newcommand{\sM}{\mathcal{M}}
\newcommand{\sN}{\mathcal{N}}
\newcommand{\sP}{\mathcal{P}}
\newcommand{\sQ}{\mathcal{Q}}
\newcommand{\sR}{\mathcal{R}}
\newcommand{\sS}{\mathcal{S}}
\newcommand{\sT}{\mathcal{T}}
\newcommand{\sU}{\mathcal{U}}
\newcommand{\sV}{\mathcal{V}}
\newcommand{\sW}{\mathcal{W}}
\newcommand{\sX}{\mathcal{X}}
\newcommand{\sY}{\mathcal{Y}}
\newcommand{\sZ}{\mathcal{Z}}

\DeclareMathOperator{\Spec}{Spec}
\DeclareMathOperator{\Proj}{Proj}
\DeclareMathOperator{\Pic}{Pic}
\DeclareMathOperator{\Cl}{Cl}
\DeclareMathOperator{\Div}{Div}
\DeclareMathOperator{\Supp}{Supp}
\DeclareMathOperator{\Ex}{Ex}
\DeclareMathOperator{\Hom}{Hom}
\DeclareMathOperator{\Ext}{Ext}
\DeclareMathOperator{\Tor}{Tor}
\DeclareMathOperator{\End}{End}
\DeclareMathOperator{\Aut}{Aut}
\DeclareMathOperator{\Gal}{Gal}
\DeclareMathOperator{\Sym}{Sym}
\DeclareMathOperator{\Bl}{Bl}
\DeclareMathOperator{\codim}{codim}
\DeclareMathOperator{\rk}{rk}
\DeclareMathOperator{\rank}{rank}
\DeclareMathOperator{\mult}{mult}
\DeclareMathOperator{\ord}{ord}
\DeclareMathOperator{\discrep}{discrep}
\DeclareMathOperator{\totaldiscrep}{totaldiscrep}
\DeclareMathOperator{\NE}{NE}
\DeclareMathOperator{\NS}{NS}
\DeclareMathOperator{\Nef}{Nef}
\DeclareMathOperator{\Eff}{Eff}
\DeclareMathOperator{\Amp}{Amp}
\DeclareMathOperator{\Bs}{Bs}
\DeclareMathOperator{\Def}{Def}
\DeclareMathOperator{\Sing}{Sing}
\DeclareMathOperator{\Sm}{Sm}
\DeclareMathOperator{\Trace}{Trace}
\DeclareMathOperator{\Alb}{Alb}
\DeclareMathOperator{\Jac}{Jac}
\DeclareMathOperator{\Hilb}{Hilb}
\DeclareMathOperator{\Chow}{Chow}
\DeclareMathOperator{\Bir}{Bir}
\DeclareMathOperator{\Mor}{Mor}
\DeclareMathOperator{\HomMap}{Hom}
\DeclareMathOperator{\id}{id}
\DeclareMathOperator{\im}{im}
\DeclareMathOperator{\coker}{coker}
\DeclareMathOperator{\length}{length}
\DeclareMathOperator{\Jacmat}{Jac}
\DeclareMathOperator{\ch}{ch}
\DeclareMathOperator{\td}{td}
\DeclareMathOperator{\lcm}{lcm}
\DeclareMathOperator{\Tr}{Tr}
\DeclareMathOperator{\GL}{GL}
\DeclareMathOperator{\SL}{SL}
\DeclareMathOperator{\PGL}{PGL}
\DeclareMathOperator{\Gr}{Gr}
\DeclareMathOperator{\Isom}{Isom}
\DeclareMathOperator{\Ann}{Ann}
\DeclareMathOperator{\Ass}{Ass}
\DeclareMathOperator{\depth}{depth}
\DeclareMathOperator{\pd}{pd}
\DeclareMathOperator{\gon}{gon}
\DeclareMathOperator{\vol}{vol}
\DeclareMathOperator{\charac}{char}
\DeclareMathOperator{\Emb}{embdim}
\DeclareMathOperator{\edim}{edim}

\newcommand{\NEbar}{\overline{\mathrm{NE}}}
\newcommand{\rd}[1]{\lfloor #1 \rfloor}
\newcommand{\ru}[1]{\lceil #1 \rceil}
\newcommand{\fr}[1]{\{ #1 \}}
\newcommand{\et}{\textnormal{ét}}
\newcommand{\an}{\mathrm{an}}
\newcommand{\red}{\mathrm{red}}
\newcommand{\sm}{\mathrm{sm}}
\newcommand{\sing}{\mathrm{sing}}
\newcommand{\gen}{\mathrm{gen}}
\newcommand{\cDV}{\mathrm{cDV}}
\newcommand{\MMP}{\mathrm{MMP}}
\newcommand{\snc}{\mathrm{snc}}
\newcommand{\CM}{\mathrm{CM}}
\newcommand{\klt}{\mathrm{klt}}
\newcommand{\dlt}{\mathrm{dlt}}
\newcommand{\plt}{\mathrm{plt}}
\newcommand{\lc}{\mathrm{lc}}

% Clickable compact reference helper: (1.18) -> (\ref{...})
\newcommand{\kmref}[1]{(\ref{#1})}
\newcommand{\kmeqref}[1]{\eqref{#1}}

% Cover page anchor protection
\newcommand{\kmbegincover}{\hypersetup{pageanchor=false}}
\newcommand{\kmendcover}{\hypersetup{pageanchor=true}}

\endinput
