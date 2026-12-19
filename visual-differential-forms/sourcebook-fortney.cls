\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{sourcebook-fortney}[2026/12/17 v1.0 Fortney book Chinese edition]
% 项目专用类：按原书 (Fortney, A Visual Introduction to Differential Forms,
% Birkhauser 2018) 版式设计，替代已丢失的 mathtranslation.cls。
% 依据 style-spec.md 的量测。基于 ctexbook，数学字体 mtpro2，西文 Times。

% ---------- 默认书目元数据（主文件可用同名选项覆盖）----------
\newcommand{\BookTitleCN}{书名}
\newcommand{\BookTitleEN}{Book Title}
\newcommand{\OriginalAuthor}{Author}
\newcommand{\OriginalPublisher}{Publisher}
\newcommand{\OriginalYear}{Year}
\newcommand{\Translator}{译者}
% 书名/作者等元数据请在主文件导言区用 \renewcommand 设置（见 specimen/main.tex）。
% 这里仅吞掉这些选项以免传给 ctexbook 产生 unused warning。
\DeclareOption{BookTitleCN}{}
\DeclareOption{BookTitleEN}{}
\DeclareOption{OriginalAuthor}{}
\DeclareOption{OriginalPublisher}{}
\DeclareOption{OriginalYear}{}
\DeclareOption{Translator}{}
\DeclareOption{BibStyle}{}
% 其余选项透传给 ctexbook
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{ctexbook}}
\ProcessOptions\relax

% ---------- 基类：UTF8 / 手工字体集 / 双面 / 10pt ----------
% fontset=none 便于精确配对原书 Times 感：中文宋体衬线，西文 Times。
\LoadClass[UTF8,scheme=plain,fontset=none,twoside,openany,10pt]{ctexbook}

% ---------- 所需宏包 ----------
\RequirePackage{geometry}
% mtpro2 自带 \Bbbk 等符号，故不加载 amssymb 以免冲突
\RequirePackage{amsmath,amsthm,mathtools}
\RequirePackage{graphicx}
\RequirePackage[font=small,labelfont=bf,justification=raggedright,singlelinecheck=false,labelsep=space]{caption}
\renewcommand{\topfraction}{.9}
\renewcommand{\textfraction}{.08}
\renewcommand{\floatpagefraction}{.64}
\RequirePackage{tikz}
\RequirePackage{fancyhdr}
\RequirePackage{emptypage}
\RequirePackage{enumitem}
\RequirePackage{xcolor}
% 交叉引用着色（用户要求显式标出）：正文引用深蓝，引文稍深，URL 灰蓝
\definecolor{xrefblue}{HTML}{2452A8}
\definecolor{citblue}{HTML}{2B3A8C}
\definecolor{urlblue}{HTML}{3A5A8C}
\RequirePackage[unicode,bookmarksnumbered=true,colorlinks=true,linkcolor=xrefblue,citecolor=citblue,urlcolor=urlblue,anchorcolor=black]{hyperref}
\RequirePackage{bookmark}
% Use hyperref native amsthm anchors, deferred to the heading paragraph.
\RequirePackage{imakeidx}

% ---------- 数学字体：mtpro2（原书 MathTime 系）----------
% lite 模式在 XeLaTeX 下稳定；amsbb 让 \mathbb 用 amsfonts 双线体
\RequirePackage[lite,subscriptcorrection,slantedGreek,nofontinfo,amsbb]{mtpro2}
\RequirePackage{amsfonts}
% mtpro2 lite 不定义 \nsim（完整版才定义），此处补上，兼容译稿用法
\providecommand{\nsim}{\not\sim}

% ---------- 字体 ----------
% 西文正文 Times 克隆；数学由 mtpro2 承担；中文用 xeCJK 手工指定。
\setmainfont{Times New Roman}[
  Ligatures=TeX,
  BoldFont={Times New Roman Bold},
  ItalicFont={Times New Roman Italic},
  BoldItalicFont={Times New Roman Bold Italic}]
\setsansfont{TeX Gyre Heros}
\setmonofont{DejaVu Sans Mono}

% 中文正文用宋体（衬线，贴合原书 Times 衬线感，且为旧稿习惯）。
% 避免 Noto Serif SC 可变字体在 XeLaTeX 下的粗斜变体解析问题。
% 关键：把中文 BoldFont 映射到真黑体、ItalicFont 映射到真楷体，
% 于是 \textbf 中文=黑体、\emph/\textit 中文=楷体，西文仍走 Times Bold/Italic；
% 不加 AutoFakeBold/AutoFakeSlant，从根本上杜绝伪粗伪斜。
\setCJKmainfont{SimSun}[BoldFont=SimHei,ItalicFont=KaiTi,BoldItalicFont=SimHei]
\setCJKsansfont{SimHei}
\setCJKmonofont{SimSun}
% 真字体族：黑体、楷体、宋体、仿宋（供标题/定理样式显式调用）
\newCJKfontfamily\heitifont{SimHei}
\newCJKfontfamily\kaishifont{KaiTi}
\newCJKfontfamily\songfont{SimSun}
\newCJKfontfamily\fangsongfont{FangSong}
\newcommand{\heiti}{\heitifont}
\newcommand{\kaishu}{\kaishifont}
\newcommand{\fangsong}{\fangsongfont}

% ---------- 版心（style-spec §1：正文宽 174mm）----------
\geometry{
  paperwidth=210mm,paperheight=279mm,
  inner=18mm,outer=18mm,top=18mm,bottom=24mm,
  headheight=13pt,headsep=6mm,footskip=12mm,
  twoside}

% ---------- 段落：中文式段首缩进 2 字符、段间无额外间距、两端对齐 ----------
\setlength{\parindent}{2\ccwd}
\setlength{\parskip}{0pt}
\linespread{1.25}\selectfont
% 防止段末/公式前后过紧
\setlength{\abovedisplayskip}{6pt plus 2pt minus 2pt}
\setlength{\belowdisplayskip}{6pt plus 2pt minus 2pt}
\setlength{\abovedisplayshortskip}{3pt plus 1pt}
\setlength{\belowdisplayshortskip}{3pt plus 1pt}

% ---------- 浮动体与书目中文名称（贴合原书图题/文献标题）----------
\renewcommand{\figurename}{图}
\renewcommand{\tablename}{表}
\renewcommand{\bibname}{参考文献}
\renewcommand{\indexname}{索引}
\AtBeginDocument{%
  \renewcommand{\figurename}{图}%
  \renewcommand{\tablename}{表}%
  \renewcommand{\indexname}{索引}}

% ---------- 页面样式（style-spec §1：双页页眉、无横线）----------
\newcommand{\shortchaptertitle}{\chaptername\ \thechapter}
\renewcommand{\chaptermark}[1]{\markboth{\thechapter\quad #1}{}}
\renewcommand{\sectionmark}[1]{\markright{\thechapter.\arabic{section}\quad #1}}
\fancypagestyle{fortneybody}{%
  \fancyhf{}%
  \fancyhead[LE]{\small\thepage}%
  \fancyhead[RO]{\small\thepage}%
  \fancyhead[RE]{\small\leftmark}%
  \fancyhead[LO]{\small\rightmark}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{0pt}}
\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[C]{\small\thepage}%
  \renewcommand{\headrulewidth}{0pt}}
\pagestyle{fortneybody}

% ---------- 标题层级：章/节/小节一律真黑体（不用伪粗）----------
\ctexset{
  chapter={%
    name={第,章},number=\arabic{chapter},
    format=\raggedright\heitifont\fontsize{14}{16}\selectfont,aftername={\par\nobreak\nointerlineskip\vskip 3pt},
    beforeskip=4mm,afterskip=42mm,
    fixskip=true},
  section={%
    number=\thechapter.\arabic{section},
    format=\raggedright\heitifont\fontsize{11}{14}\selectfont,
    beforeskip=2.0ex plus .5ex,afterskip=1.0ex,
    fixskip=true},
  subsection={%
    number=\thechapter.\arabic{section}.\arabic{subsection},
    format=\raggedright\heitifont\fontsize{11}{14}\selectfont,
    beforeskip=1.6ex plus .4ex,afterskip=.8ex},
  subsubsection={%
    format=\raggedright\heitifont\normalsize,
    beforeskip=1.2ex,afterskip=.6ex}}

% ---------- 目录：贴合原书蓝紫条目 + 点引导线 + 三级 ----------
\RequirePackage{tocloft}
% 直接内联 HTML 颜色，避免 .toc 重读时命名颜色宏未定义
\renewcommand{\cftchapfont}{\bfseries\color[HTML]{2B3A8C}}
\renewcommand{\cftchappagefont}{\bfseries\color[HTML]{2B3A8C}}
\renewcommand{\cftsecfont}{\color[HTML]{2B3A8C}}
\renewcommand{\cftsecpagefont}{\color[HTML]{2B3A8C}}
\renewcommand{\cftsubsecfont}{\color[HTML]{2B3A8C}}
\renewcommand{\cftsubsecpagefont}{\color[HTML]{2B3A8C}}
% 点引导线用 tocloft 默认 \cftdotfill，无需重定义内部 \cftdot
\setlength{\cftbeforesecskip}{2pt}
\setlength{\cftbeforesubsecskip}{1pt}
\cftsetindents{section}{0em}{3.3em}
\cftsetindents{subsection}{3.3em}{4.2em}
\renewcommand{\contentsname}{目录}
\newcommand{\makecontents}{\tableofcontents}

% ---------- 定理类环境（保留译稿编号归属：问题/定理按章、定义按节、图按章）----------
% 标题一律真黑体，正文楷体；均不用伪粗伪斜。
\newtheoremstyle{fortneystmt}{6pt}{6pt}
  {\kaishifont}{}                    % 正文：楷体
  {\heitifont}{}                     % 标题：真黑体
  {.6em}                             % 标题后间距
  {\thmname{#1}\thmnumber{ #2}\thmnote{ (#3)}}
\newtheoremstyle{fortneydef}{6pt}{6pt}
  {\kaishifont}{}
  {\heitifont}{}
  {.6em}
  {\thmname{#1}\thmnumber{ #2}\thmnote{ (#3)}}
\newtheoremstyle{fortneyremark}{6pt}{6pt}
  {\kaishifont}{}
  {\heitifont}{}
  {.6em}
  {\thmname{#1}\thmnumber{ #2}\thmnote{ (#3)}}

\theoremstyle{fortneystmt}
\newtheorem{theorem}{定理}[chapter]
\newtheorem{lemma}{引理}[chapter]
\newtheorem{corollary}[theorem]{推论}
\newtheorem{proposition}[theorem]{命题}
\newtheorem{problem}{问题}[chapter]
\newtheorem{question}{问题}[chapter]
\theoremstyle{fortneydef}
\newtheorem{definition}{定义}[section]
\newtheorem{example}{例}[chapter]
\theoremstyle{fortneyremark}
\newtheorem{remark}{注}[chapter]

\renewcommand{\proofname}{证明}
% proofname 显式真楷体（amsthm 默认 \itshape，这里改为楷体族，杜绝伪斜；标点用英文句点）
\renewenvironment{proof}[1][\proofname]{\par
  \pushQED{\qed}%
  \normalfont\topsep6\p@\@plus6\p@\relax
  \trivlist
  \item[\hskip\labelsep\kaishifont #1\@addpunct{.}]\ignorespaces}{%
  \popQED\endtrivlist\@endpefalse}

% property：原书边注式带标签命题（用法 \begin{property}{1}）
\newenvironment{property}[1]{%
  \par\medskip\noindent\phantomsection\def\@currentlabel{#1}{\heitifont 性质 #1}：\ignorespaces}{%
  \par\medskip}

% ---------- 图：按章编号 ----------
\counterwithin{figure}{chapter}
\renewcommand{\thefigure}{\thechapter.\arabic{figure}}
\renewcommand{\theHfigure}{\thechapter.\arabic{figure}}
\counterwithin{equation}{section}
\renewcommand{\theequation}{\arabic{section}.\arabic{equation}}
\renewcommand{\theHequation}{\theHsection.\arabic{equation}}

% ---------- 术语索引：兼容 \newterm{key}{中文}{English} ----------
% 首次出现：粗体中文 + （English）并写入索引；其后正常书写。
% |hyperpage 让索引页码成为可点击交叉引用（hyperref 提供 \hyperpage）
\makeindex
\newcommand{\newterm}[3]{%
  \textbf{#2}(#3)\index{#2@#2|hyperpage}}%

% ---------- 参考文献：biblatex numeric（类内加载，主文件只 addbibresource）----------
\RequirePackage[backend=biber,style=numeric,sorting=nyt]{biblatex}
\DefineBibliographyStrings{english}{bibliography={参考文献}, references={参考文献}}
\renewcommand{\bibname}{参考文献}
% 书目标题显式中文化
\newcommand{\makebibliography}{\printbibliography[heading=bibintoc,title={\bibname}]}

% ---------- 封面：复刻原书 Birkhäuser 封面（青绿底 + 白字 + 半透明斜块 + 红竖条）----------
% 实测原书封面底色 RGB(71,128,115)=#478073，红竖条 RGB(220,41,26)=#DC291A。
% 出版社标志属真实商标，不臆造图形，仅以字标文字置于右下（与原书位置一致）。
\definecolor{coverteal}{HTML}{478073}
\definecolor{coverred}{HTML}{DC291A}
\newcommand{\makecover}{%
  \pagenumbering{alph}% 封面用字母页码，避免 page.1 与正文第 1 页锚点冲突
  \begin{titlepage}
    \thispagestyle{empty}
    \begin{tikzpicture}[remember picture,overlay]
      % 满版青绿底
      \fill[coverteal] (current page.south west) rectangle (current page.north east);
      % 半透明斜置色块（原书封面为 2~3 个倾斜矩形叠压，白/浅色低透明度）
      \begin{scope}[opacity=.10]
        \fill[white,rotate=18] (current page.center) ++(-95mm,55mm) rectangle ++(68mm,120mm);
        \fill[white,rotate=18] (current page.center) ++(-30mm,-25mm) rectangle ++(120mm,95mm);
      \end{scope}
      \begin{scope}[opacity=.06]
        \fill[black,rotate=-12] (current page.center) ++(-10mm,40mm) rectangle ++(80mm,110mm);
      \end{scope}
      % 左上红色竖条（贴左边距内侧，自顶向下约 1/6 页高）
      \fill[coverred] ([xshift=8mm]current page.north west) rectangle ++(1.6mm,-46mm);
    \end{tikzpicture}
    % 封面文字：白字、左对齐于文本区，作者在上、大字书名居中偏下、译者在下。
    \begin{tikzpicture}[remember picture,overlay]
      \node[anchor=north west,text=white] at ([xshift=18mm,yshift=-34mm]current page.north west)
        {\Large\OriginalAuthor};
      \node[anchor=north west,text=white,align=left,text width=174mm] at ([xshift=18mm,yshift=-122mm]current page.north west)
        {\fontsize{27pt}{34pt}\selectfont\heitifont \BookTitleCN};
      \node[anchor=north west,text=white,align=left,text width=150mm] at ([xshift=18mm,yshift=-176mm]current page.north west)
        {\large \BookTitleEN};
      \node[anchor=north west,text=white] at ([xshift=18mm,yshift=-212mm]current page.north west)
        {译者：\Translator};
      \node[anchor=south east,text=white] at ([xshift=-18mm,yshift=14mm]current page.south east)
        {\itshape\OriginalPublisher\ \OriginalYear};
    \end{tikzpicture}
  \end{titlepage}}

% ---------- 索引打印 ----------
\newcommand{\printterminology}{%
  \AddToHookNext{env/theindex/begin}{\phantomsection\addcontentsline{toc}{chapter}{\indexname}}%
  \printindex}

\endinput

