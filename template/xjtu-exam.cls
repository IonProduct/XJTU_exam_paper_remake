\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{xjtu-exam}[2026/12/08 Reference exam layout]
\LoadClass[UTF8,fontset=none,a4paper,zihao=-4]{ctexart}
\RequirePackage[left=85bp,right=60bp,top=46bp,bottom=75bp]{geometry}
\RequirePackage{amsmath,amssymb,graphicx,enumitem,needspace,eso-pic,lastpage}
\RequirePackage{unicode-math}
\setCJKmainfont{NotoSerifCJKsc-Regular.otf}[Path=fonts/,BoldFont=NotoSerifCJKsc-Bold.otf]
\setmainfont{texgyretermes-regular.otf}[BoldFont=texgyretermes-bold.otf,ItalicFont=texgyretermes-italic.otf]
\setmathfont{STIXTwoMath-Regular.otf}
\linespread{1}
\AtBeginDocument{\special{pdf:minorversion 7}}
\pagestyle{empty}
\setlength{\parindent}{0pt}
\setlength{\parskip}{0pt}
\AtBeginDocument{\fontsize{12.6bp}{24.5bp}\selectfont}
% Dimensions below are PDF big points (1/72 inch), measured from the reference.
\newcommand{\AtXY}[3]{\put(#1,\dimexpr841.89bp-#2bp\relax){#3}}
\AddToShipoutPictureBG{\AtPageLowerLeft{%
 \setlength{\unitlength}{1bp}\linethickness{0.5bp}%
 \put(75,61.89){\framebox(470,745){}}%
 \put(545,48){\makebox(0,0)[r]{\fontsize{9.8bp}{12bp}\selectfont 第\,\thepage\,页 / 共\,\pageref{LastPage}\,页}}}}
\newcommand{\ExamHeader}{%
 \AddToShipoutPictureFG*{\AtPageLowerLeft{%
  \setlength{\unitlength}{1bp}\linethickness{0.5bp}%
  \AtXY{260}{75.9}{\makebox(0,0)[b]{\fontsize{22bp}{26bp}\selectfont\bfseries 西安交通大学考试题}}%
  \put(416,737.89){\framebox(116,47){}}\put(474,737.89){\line(0,1){47}}%
  \AtXY{445}{87.9}{\makebox(0,0)[b]{\fontsize{19bp}{22bp}\selectfont\bfseries 成绩}}%
  \AtXY{97}{121.9}{{\fontsize{15bp}{18bp}\selectfont\bfseries 课\quad 程}}%
  \AtXY{201}{121.9}{\makebox(0,0)[b]{\fontsize{11.5bp}{14bp}\selectfont\bfseries\ExamCourse\ \ExamVariant}}%
  \put(155,716.89){\line(1,0){94}}%
  \AtXY{96}{148.9}{{\fontsize{10.6bp}{13bp}\selectfont 学\qquad 院}}%
  \AtXY{96}{172.9}{{\fontsize{10.6bp}{13bp}\selectfont 专业班号}}%
  \AtXY{96}{196.9}{{\fontsize{10.6bp}{13bp}\selectfont 姓\qquad 名}}%
  \put(159,690.89){\line(1,0){97}}\put(159,666.89){\line(1,0){97}}\put(159,642.89){\line(1,0){97}}%
  \AtXY{275}{148.9}{{\fontsize{10.6bp}{13bp}\selectfont 考 试 日 期}}%
  \AtXY{338}{148.9}{{\fontsize{10.6bp}{13bp}\selectfont\ExamDate}}%
  \put(338,690.89){\line(1,0){110}}%
  \AtXY{266}{196.9}{{\fontsize{10.6bp}{13bp}\selectfont 学\quad 号}}%
  \put(298,642.89){\line(1,0){69}}%
  \AtXY{422}{196.9}{{\fontsize{10.5bp}{13bp}\selectfont 期中}}%
  \AtXY{482}{196.9}{{\fontsize{10.5bp}{13bp}\selectfont 期末}}%
  \put(446,638.89){\framebox(22,22){}}\put(506,638.89){\framebox(22,22){}}%
  \AtXY{85}{224.9}{{\fontsize{12bp}{15bp}\selectfont\bfseries\ExamNotice}}%
 }}%
 \vspace*{179bp}}
\newcommand{\ExamSection}[1]{\par\Needspace{3\baselineskip}{\fontsize{13.4bp}{24.5bp}\selectfont\bfseries #1\par}\vspace{2bp}}
\newenvironment{questions}[1][13bp]{\begin{enumerate}[label=\arabic*、,leftmargin=22bp,labelsep=0bp,itemindent=0bp,labelwidth=22bp,align=left,topsep=0bp,itemsep=#1,parsep=0bp,partopsep=0bp]}{\end{enumerate}}
\newenvironment{subquestions}{\begin{enumerate}[label=（\arabic*）,leftmargin=28bp,labelwidth=28bp,labelsep=0bp,align=left,topsep=0bp,itemsep=3.5bp,parsep=0bp]}{\end{enumerate}}
\newcommand{\Blank}[1][24bp]{\underline{\makebox[#1]{}}}
\newcommand{\MajorQuestion}[2]{\par\addvspace{9bp}\Needspace{3\baselineskip}\textbf{#1、（本题 #2 分）}}
\newcommand{\ExamFigure}[2]{\par\noindent\makebox[\linewidth][c]{\includegraphics[width=#1]{#2}}\par}
