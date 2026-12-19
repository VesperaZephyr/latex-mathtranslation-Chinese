\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{count3264book}[2026/12/18 Original-style Chinese apparatus for 3264]
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax
\LoadClass[11pt,UTF8,scheme=plain,fontset=fandol,twoside,openright]{ctexbook}
\RequirePackage{geometry}
\geometry{paperwidth=504bp,paperheight=720bp,inner=59bp,outer=58bp,
  top=68.75bp,bottom=48bp,headheight=15bp,headsep=17.5bp,footskip=25bp}
\RequirePackage{amsmath,amssymb,amsfonts,amsthm,mathtools,mathrsfs}
\RequirePackage{array,booktabs,longtable,tabularx,multicol,graphicx,xcolor}
\RequirePackage{tikz,tikz-cd}
\usetikzlibrary{calc,positioning,arrows.meta,decorations.markings,intersections,backgrounds}
\RequirePackage[explicit]{titlesec}
\RequirePackage{fancyhdr,emptypage,enumitem,caption,etoolbox,xparse}
\RequirePackage[unicode,hidelinks,bookmarksnumbered]{hyperref}
% Distinguish original printed footnotes from editorial notes; original author marks remain literal.
\renewcommand{\thefootnote}{E\arabic{footnote}}
\newcommand{\sourcefootnote}[2][1]{\begingroup\renewcommand{\thefootnote}{\arabic{footnote}}\footnote[#1]{#2}\endgroup}

\newcommand{\CUChineseTitle}{3264 与计数几何}
\newcommand{\CUChineseSubtitle}{代数几何进阶}
\newcommand{\CUEnglishTitle}{3264 and All That}
\newcommand{\CUEnglishSubtitle}{A Second Course in Algebraic Geometry}
\newcommand{\CUBuildDate}{\number\year 年\number\month 月\number\day 日}
\newif\ifCUpreview
\ifdefined\CUPartialBuild\CUpreviewtrue\else\CUpreviewfalse\fi
\ifdefined\CUSpecimenBuild\CUpreviewtrue\fi
\AtBeginDocument{%
 \hypersetup{pdftitle={\CUChineseTitle},pdfsubject={\CUChineseSubtitle},
              pdfauthor={David Eisenbud and Joe Harris}}%
}

% Approximate the original Nimbus Roman/Sans metrics with free OTF if available.
\IfFontExistsTF{texgyretermes-regular.otf}{%
  \setmainfont{texgyretermes-regular.otf}[BoldFont=texgyretermes-bold.otf,
   ItalicFont=texgyretermes-italic.otf,BoldItalicFont=texgyretermes-bolditalic.otf,Ligatures=TeX]%
}{\IfFileExists{/usr/share/fonts/opentype/urw-base35/NimbusRoman-Regular.otf}{%
  \setmainfont{NimbusRoman-Regular.otf}[Path=/usr/share/fonts/opentype/urw-base35/,
    BoldFont=NimbusRoman-Bold.otf,ItalicFont=NimbusRoman-Italic.otf,
    BoldItalicFont=NimbusRoman-BoldItalic.otf,Ligatures=TeX]%
}{}}
\IfFontExistsTF{texgyreheros-regular.otf}{%
  \setsansfont{texgyreheros-regular.otf}[BoldFont=texgyreheros-bold.otf,
   ItalicFont=texgyreheros-italic.otf,BoldItalicFont=texgyreheros-bolditalic.otf,Ligatures=TeX]%
}{\IfFileExists{/usr/share/fonts/opentype/urw-base35/NimbusSans-Regular.otf}{%
  \setsansfont{NimbusSans-Regular.otf}[Path=/usr/share/fonts/opentype/urw-base35/,
    BoldFont=NimbusSans-Bold.otf,ItalicFont=NimbusSans-Italic.otf,
    BoldItalicFont=NimbusSans-BoldItalic.otf,Ligatures=TeX]%
}{}}
\DeclareFontFamily{U}{rsfs}{\skewchar\font127 }
\DeclareFontShape{U}{rsfs}{m}{n}{<-6.5> rsfs5 <6.5-8> rsfs7 <8-> rsfs10}{}
\renewcommand\normalsize{%
  \@setfontsize\normalsize{11.15bp}{14.77bp}%
  \abovedisplayskip=7bp plus 2bp minus 2bp
  \belowdisplayskip=7bp plus 2bp minus 2bp
  \abovedisplayshortskip=3bp plus 2bp
  \belowdisplayshortskip=5bp plus 2bp minus 2bp
  \let\@listi\@listI}
\renewcommand\small{\@setfontsize\small{10.18bp}{13.15bp}}
\renewcommand\footnotesize{\@setfontsize\footnotesize{9.17bp}{11.2bp}}
\AtBeginDocument{\normalsize\setlength{\topskip}{11.15bp}}
\setlength{\parindent}{19.5bp}
\setlength{\parskip}{0bp}
\setlength{\emergencystretch}{1.4em}
\setlength{\jot}{3.2bp}
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}
\raggedbottom
\setlist{nosep,leftmargin=1.75em}
\setlist[enumerate,1]{label=(\arabic*),align=left}
\setlist[enumerate,2]{label=(\alph*),align=left}
\setlength{\textfloatsep}{13bp plus 5bp minus 3bp}
\setlength{\intextsep}{12bp plus 4bp minus 3bp}
\setlength{\abovecaptionskip}{8bp}
\setlength{\belowcaptionskip}{2bp}

\ctexset{chapter/name={第,章},appendix/name={附录,}}
\definecolor{CUstrip}{rgb}{0.904,0.907,0.911}
\definecolor{CUcoverbg}{RGB}{173,194,203}
\definecolor{CUcovertype}{RGB}{29,41,48}
\definecolor{CUcovermuted}{RGB}{65,91,103}
\definecolor{CUcircle}{RGB}{174,62,59}
\newif\ifCU@app
\pretocmd{\appendix}{\global\CU@apptrue}{}{}
\newcommand{\CU@chapcaption}{\ifCU@app 附录\else 第\fi}
\newcommand{\CU@chapterrow}{%
 \ifCU@app 附录\enspace\thechapter
 \else 第\enspace{\fontsize{50.9bp}{55bp}\selectfont\thechapter}\enspace 章\fi}
\newcommand{\CU@rowheight}[3]{%
 \hbox to \linewidth{\normalfont\rmfamily\fontsize{35.65bp}{42.78bp}\selectfont
   \rule[-#2]{0pt}{#1}#3\hfil}}
\newcommand{\CU@chapterbox}[1]{%
 \noindent\vbox{\hsize=\linewidth
   \hrule height .407bp width\hsize
   \nointerlineskip
   \ifCU@app\CU@rowheight{54.7bp}{15.15bp}{\CU@chapterrow}%
   \else\CU@rowheight{65.25bp}{14.6bp}{\CU@chapterrow}\fi
   \nointerlineskip\hrule height .407bp width\hsize
   \vskip 20bp\nointerlineskip
   \normalfont\rmfamily\fontsize{35.65bp}{42.78bp}\selectfont
   \raggedright\noindent\strut #1\strut\par}}
\newcommand{\CU@plainbox}[1]{%
 \noindent\vbox{\hsize=\linewidth
   \hrule height .407bp width\hsize
   \nointerlineskip\CU@rowheight{64.5bp}{24.35bp}{#1}%
   \nointerlineskip\hrule height .407bp width\hsize}}
\titleformat{\chapter}[block]{\normalfont}{}{0pt}{\CU@chapterbox{#1}}
\titleformat{name=\chapter,numberless}[block]{\normalfont}{}{0pt}{\CU@plainbox{#1}}
\titlespacing*{\chapter}{0pt}{-1.9bp}{72bp}
\titlespacing*{name=\chapter,numberless}{0pt}{-1.9bp}{60bp}
\titleformat{\section}[hang]{\normalfont\sffamily\bfseries\fontsize{18.33bp}{22bp}\selectfont}
  {\thesection}{.52em}{#1}
\titleformat{name=\section,numberless}[hang]{\normalfont\sffamily\bfseries\fontsize{18.33bp}{22bp}\selectfont}
  {}{0pt}{#1}
\titlespacing{\section}{0pt}{23.5bp plus 3bp minus 3bp}{8bp}
\newcommand{\CU@subcategory}[2]{%
 \begingroup\setlength{\fboxsep}{3bp}%
 \noindent\makebox[\linewidth][l]{\hspace*{-4bp}\colorbox{CUstrip}{\parbox[t]{\linewidth}{%
   \raggedright\strut#1#2\strut}}}\endgroup}
\titleformat{\subsection}[block]{\normalfont\sffamily\fontsize{16.3bp}{18.7bp}\selectfont}
  {}{0pt}{\CU@subcategory{\thesubsection\enspace}{#1}}
\titleformat{name=\subsection,numberless}[block]{\normalfont\sffamily\fontsize{16.3bp}{18.7bp}\selectfont}
  {}{0pt}{\CU@subcategory{}{#1}}
\titlespacing{\subsection}{0pt}{14bp plus 2bp minus 2bp}{7.7bp}
\titleformat{\paragraph}[runin]{\normalfont\bfseries}{\theparagraph}{.5em}{#1}
\titlespacing{\paragraph}{0pt}{7bp plus 1bp minus 1bp}{.52em}
\newcommand{\keynote}{\par\noindent\textbf{导读问题}\par\nobreak\smallskip}
\newcommand{\sourceepigraph}[1]{\par\begingroup\sffamily\footnotesize\noindent#1\par\endgroup\vspace{13bp}}

\newsavebox{\CU@headbox}
\newcommand{\CU@fithead}[2]{%
 \sbox{\CU@headbox}{#2}%
 \ifdim\wd\CU@headbox>#1\resizebox{#1}{!}{\usebox{\CU@headbox}}%
 \else\usebox{\CU@headbox}\fi}
\DeclareRobustCommand{\CUevenhead}[2]{%
 \textbf{\thepage}\,\vrule height 9bp depth 1.3bp width .407bp\enspace#1%
 \hfill\CU@fithead{.67\headwidth}{#2}}
\DeclareRobustCommand{\CUoddhead}[2]{%
 \CU@fithead{.66\headwidth}{#1}\hfill#2\enspace%
 \vrule height 9bp depth 1.3bp width .407bp\,\textbf{\thepage}}
\renewcommand{\chaptermark}[1]{%
 \ifCU@app
  \markboth{\protect\CUevenhead{附录\space\thechapter}{#1}}%
            {\protect\CUoddhead{#1}{附录\space\thechapter}}%
 \else
  \markboth{\protect\CUevenhead{第\space\thechapter\space 章}{#1}}%
            {\protect\CUoddhead{#1}{第\space\thechapter\space 章}}%
 \fi}
\renewcommand{\sectionmark}[1]{\markright{\protect\CUoddhead{#1}{第\space\thesection\space 节}}}
\newcommand{\CUbackmarks}[1]{%
 \markboth{\protect\CUevenhead{}{#1}}{\protect\CUoddhead{#1}{}}}
\fancypagestyle{CUbody}{%
 \fancyhf{}\fancyhead[CE]{\sffamily\normalsize\nouppercase{\leftmark}}%
 \fancyhead[CO]{\sffamily\normalsize\nouppercase{\rightmark}}%
 \renewcommand{\headrulewidth}{.407bp}}
\fancypagestyle{plain}{\fancyhf{}\renewcommand{\headrulewidth}{0pt}}
\pagestyle{CUbody}
\renewcommand{\contentsname}{目录}
\renewcommand{\bibname}{参考文献}
\renewcommand{\indexname}{索引}
\renewcommand{\figurename}{图}
\renewcommand{\tablename}{表}
\renewcommand{\proofname}{证明}
\renewcommand{\floatpagefraction}{.68}
\captionsetup{font=small,labelfont=normalfont,labelsep=space,justification=centering,
              singlelinecheck=true,skip=8bp}
\renewcommand{\thefigure}{\thechapter.\arabic{figure}}
\renewcommand{\thetable}{\thechapter.\arabic{table}}
\newcommand{\sourcecaption}[3]{%
 \begingroup\renewcommand{\thefigure}{#1}\caption{#3}\label{#2}\endgroup}
\newcommand{\sourcesubfigure}[2]{\textup{(#1)\enspace #2}}
\renewcommand\tableofcontents{%
 \chapter*{\contentsname}\CUbackmarks{\contentsname}\vspace*{-15bp}\@starttoc{toc}}
\renewcommand*\l@chapter[2]{%
 \ifnum\c@tocdepth>\m@ne
  \addpenalty{-\@highpenalty}\vskip .72em plus .15em
  \begingroup
    \bfseries\fontsize{15.5bp}{18.4bp}\selectfont\def\@dotsep{10000}%
    \@dottedtocline{0}{0pt}{5.15em}{#1}{\normalfont\normalsize#2}%
  \endgroup
 \fi}
\renewcommand*\l@section[2]{\@dottedtocline{1}{2.7em}{3.85em}{\bfseries #1}{#2}}
\renewcommand*\l@subsection[2]{\@dottedtocline{2}{6.55em}{3.85em}{#1}{#2}}
\setlength{\columnsep}{18bp}
\newenvironment{CUindex}{%
 \chapter*{\indexname}\addcontentsline{toc}{chapter}{\indexname}\CUbackmarks{\indexname}%
 \setlength{\multicolsep}{0bp}\vspace*{-12bp}\begin{multicols}{2}\fontsize{8.45bp}{10.5bp}\selectfont
 \setlength\parindent{0pt}\setlength\parskip{0pt}\raggedright%
}{\end{multicols}}
\newcommand{\indexline}[3][0]{\par\noindent
  \hangindent=\dimexpr 8.15bp * \numexpr #1+1\relax\relax \hangafter=1%
  \hspace*{\dimexpr 8.15bp * #1\relax}#2,\enspace#3\par}
\newenvironment{CUreferences}{%
 \chapter*{\bibname}\addcontentsline{toc}{chapter}{\bibname}\CUbackmarks{\bibname}%
 \begingroup\footnotesize\setlength\parindent{0pt}}{\endgroup}
\newcommand{\referenceentry}[3]{\par\noindent\hangindent=8.15bp\hangafter=1%
 \phantomsection\label{#1}#2\enspace#3\par\vspace{.3bp}}
\newcommand{\CUnumberedmatter}{\mainmatter\setcounter{chapter}{-1}}
\newcommand{\CUchapterfile}[2]{\InputIfFileExists{#2}{\setcounter{chapter}{\numexpr#1-1\relax}}{\CUmissaudit{#2}}}
\newcommand{\CUoptionalfile}[1]{\InputIfFileExists{#1}{}{\CUmissaudit{#1}}}
\newcommand{\CUmissaudit}[1]{%
 \ifCUpreview\ClassWarningNoLine{count3264book}{Preview omits missing source file #1}%
 \else\ClassError{count3264book}{Required source file #1 is missing}{Use tools/build.sh preview only for expressly incomplete proofs.}\fi}

% Original page marks and printed tags are different namespaces.
% No visible text and no forced page break are introduced by \origpage.
\newcommand{\origpage}[1]{%
 \@ifundefined{CU@original@#1}{%
  \global\expandafter\let\csname CU@original@#1\endcsname\@empty
  \begingroup\phantomsection\def\@currentlabel{#1}\label{srcp:#1}\endgroup
 }{\ClassWarning{count3264book}{Duplicate original-page marker #1}}}
\newcounter{CUsourceitem}
\providecommand{\theHCUsourceitem}{\arabic{CUsourceitem}}
\newCJKfontfamily\CUtheoremit{FandolKai-Regular.otf}[ItalicFont=FandolKai-Regular.otf]
\newcommand{\CU@statementfont}[1]{%
 \ifstrequal{#1}{定理}{\itshape\CUtheoremit}{%
 \ifstrequal{#1}{命题}{\itshape\CUtheoremit}{%
 \ifstrequal{#1}{引理}{\itshape\CUtheoremit}{%
 \ifstrequal{#1}{推论}{\itshape\CUtheoremit}{\upshape}}}}}
\newenvironment{srcitem}[3]{%
 \par\addvspace{7bp}\noindent
 \refstepcounter{CUsourceitem}\def\@currentlabel{#2}%
 \ifstrempty{#3}{}{\label{#3}}%
 \textbf{#1\ifstrempty{#2}{}{\space#2}.}\enspace\CU@statementfont{#1}\ignorespaces
}{\par\addvspace{7bp}\ignorespacesafterend}
\DeclareRobustCommand{\sourceref}[2]{%
 \@ifundefined{r@#1}{%
   \G@refundefinedtrue
   \ClassWarning{count3264book}{SOURCE-REF unresolved key '#1'}%
   #2%
 }{\hyperref[#1]{#2}}}
\pdfstringdefDisableCommands{\def\origpage#1{}\def\sourceref#1#2{#2}}

\newcommand{\CU@covermark}{%
 \ifCUpreview
  \ifdefined\CUSpecimenBuild 排版样张（选译）\else 中文译稿 · 未完本\fi
 \else 中文译本（终审修订版）\fi}
\newcommand{\CUmakecover}{%
 \hypersetup{pageanchor=false}\thispagestyle{empty}%
 \begin{tikzpicture}[remember picture,overlay,x=1bp,y=1bp]
  \coordinate (sw) at (current page.south west);
  \fill[CUcoverbg] (sw) rectangle (current page.north east);
  \begin{scope}[shift={(sw)},even odd rule]
   \clip (0,0) rectangle (504,720);
   \draw[CUcovermuted,opacity=.115,line width=2.6bp] (355,205) circle[radius=308];
   \draw[CUcovermuted,opacity=.095,line width=2.1bp] (140,541) circle[radius=258];
   \draw[CUcovermuted,opacity=.095,line width=2.1bp] (395,631) circle[radius=154];
   \draw[CUcovermuted,opacity=.11,line width=2.5bp] (407,3) circle[radius=147];
   \node[font=\sffamily\bfseries\fontsize{38bp}{45bp}\selectfont,text=CUcovertype] at (252,616) {\CUChineseTitle};
   \node[font=\sffamily\fontsize{21bp}{25bp}\selectfont,text=CUcovermuted] at (252,565) {\CUChineseSubtitle};
   \node[font=\sffamily\bfseries\fontsize{13bp}{16bp}\selectfont,text=CUcovertype] at (252,522) {\MakeUppercase{\CUEnglishTitle}};
   \node[font=\sffamily\bfseries\fontsize{15bp}{18bp}\selectfont,text=CUcovertype] at (252,471) {DAVID EISENBUD\enspace /\enspace JOE HARRIS};
   \begin{scope}[shift={(15,711)},x=.63bp,y=-.63bp,line width=1.9bp]
    % Apollonius problem: eight circles tangent to the three black circles.
    % Coordinates measured approximately from cover; red circles recomputed.
    \foreach \u/\v/\r in {266.1/650.4/133.3,462.9/684.2/165.36,362.6/815.4/166.05}
     \draw[CUcovertype] (\u,\v) circle[radius=\r];
    \foreach \u/\v/\r in {293.18/863.55/81.56,470.05/596.73/77.60,
      439.16/769.52/76.80,230.50/609.19/78.84,263.33/741.41/42.24,
      355.44/613.02/36.46,373.67/720.43/261.66,342.58/695.52/44.51}
     \draw[CUcircle] (\u,\v) circle[radius=\r];
   \end{scope}
   \node[font=\sffamily\small,text=CUcovertype] at (252,42) {\CU@covermark};
  \end{scope}
 \end{tikzpicture}\null\clearpage}
\newcommand{\CUmaketitleleaf}{%
 \cleardoublepage\thispagestyle{empty}\begingroup\centering
 \null\vspace*{23bp}%
 {\fontsize{23bp}{28bp}\selectfont\CUChineseTitle\par}%
 \vspace{8bp}{\fontsize{15bp}{20bp}\selectfont\CUChineseSubtitle\par}%
 \vspace{10bp}{\fontsize{12bp}{16bp}\selectfont\CUEnglishTitle\par}%
 \vspace{28bp}{\fontsize{11bp}{13bp}\selectfont DAVID EISENBUD\par}%
 \vspace{2bp}{\fontsize{8bp}{10bp}\selectfont\itshape University of California, Berkeley\par}%
 \vspace{17bp}{\fontsize{11bp}{13bp}\selectfont JOE HARRIS\par}%
 \vspace{2bp}{\fontsize{8bp}{10bp}\selectfont\itshape Harvard University\par}%
 \vfill
 {\small\CU@covermark\par 底本：Cambridge University Press，2016\par
  编译日期：\CUBuildDate\par}%
 \vspace*{9bp}\par\endgroup\clearpage\hypersetup{pageanchor=true}}
\endinput
