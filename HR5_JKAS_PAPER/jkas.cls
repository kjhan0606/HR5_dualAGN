%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Journal of the Korean Astronomical Society (JKAS)
% LaTeX 2e template for articles (version 2023/01/01)
% o 2018/11/22 (by Sascha Trippe)
%   - Write sample & templete TeX file (sample.tex, templete.tex)
%   - Modify typesetting (jkas.cls)
% o 2023/01/01 (by Kilho Baek)
%   * Renew design & typesetting (jkas.cls)
%     1. Font
%        [Old] Times
%        [New] NewTX
%     2. Page design
%        - Haeder : colored banner, publisher logo, ADS, DOI, ...
%        - Footer : running author, page number
%        - Title/subtitles : color, font size, spacing
%        - Margin
%     3. Information links
%        - DOI of this article at bottom right of the banner
%        - ADS abstract of this article at bottom left of the banner
%        - JKAS website in text at left of the banner
%        - KAS (publisher) website in KAS logo at right of the banner
%        - Author(s) ORCID in author name & ORCID logo next to the name
%     4. References
%        [Old] Use thebibliography environment & \bibitem command
%        [New] Use \bibliography command & BibTeX for AAS
%        - Refer to AAS bibliography style (aasjournal+jkas.bst)
%
%   * Modify sample & templete TeX file (sample.tex, templete.tex)
%     1. Add date of publication (\def\published)
%     2. Modify \author command to add ORCID link
%        [Old] \author[1,2]{Author~Name}
%        [New] \author[1,2]{Author~Name}{0000-0000-0000-0000}
%     3. Change bibliography to AAS style
%        [Old] \bibitem[]{} (type all references to JAKS Style)
%        [New] \bibliography{jkas-sample}
%   
% Questions? Comments? Bug reports? Visit: http://jkas.kas.org
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%% FUNDAMENTAL DECLARATIONS %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{jkas}[2023/01/01 JKAS class v1.0]
\LoadClass[10pt,a4paper,twoside,twocolumn]{article}

\usepackage{aasmacros+jkas}
\RequirePackage[dvipsnames]{xcolor}

% JKAS Info.
\def\jkasname{Journal of the Korean Astronomical Society}
\def\jkasabbr{J. Korean Astron. Soc.}
\def\jkasacro{JKAS}
\def\jkasdoi{10.5303/\jkasacro.\year.\volume.\issue.\beginpage}

% JKAS Color
\definecolor{jkasTitleColor}{rgb}{0.02, 0.27, 0.52}
\definecolor{jkasSectnColor}{rgb}{0.02, 0.27, 0.52}
\definecolor{jkasHyperColor}{RGB}{0, 71, 160} % 태극기
\definecolor{jkasAffilColor}{rgb}{0.35, 0.35, 0.35}
\definecolor{jkasHeaderColor}{rgb}{0.02, 0.27, 0.52}

% Dimensions
% top margin
\newdimen{\jkastopmargin}\setlength{\jkastopmargin}{20mm}
\newdimen{\jkasheadhgt}\setlength{\jkasheadhgt}{10mm}
\newdimen{\jkasheadsep}\setlength{\jkasheadsep}{5mm}
% bottom margin
\newdimen{\jkasbotmargin}\setlength{\jkasbotmargin}{25mm}
\newdimen{\jkasfootskip}\setlength{\jkasfootskip}{10mm}
% left margin
\newdimen{\jkasleftmargin}\setlength{\jkasleftmargin}{15mm}
\newdimen{\jkasleftnote}\setlength{\jkasleftnote}{0mm}
\newlength{\jkasleft}\setlength{\jkasleft}{\dimexpr(\jkasleftmargin + \jkasleftnote)}
% right margin
\newdimen{\jkasrightmargin}\setlength{\jkasrightmargin}{15mm}
\newdimen{\jkasrightnote}\setlength{\jkasrightnote}{0mm}
\newlength{\jkasright}\setlength{\jkasright}{\dimexpr(\jkasrightmargin + \jkasrightnote)}
% line thickness
\newlength{\jkasrulethick}\setlength{\jkasrulethick}{1.3pt}

% Font (New TX)
\RequirePackage{amsmath, amssymb}
\usepackage[T1]{fontenc}
\usepackage{newtxtext}

% Layout
\RequirePackage[nomarginpar]{geometry}
\geometry{a4paper, left=\jkasleft, right=\jkasright, top=\jkastopmargin, bottom=\jkasbotmargin, headsep=\jkasheadsep, footskip=\jkasfootskip, headheight=\jkasheadhgt}

% \linespread{0.9375} % 10/11.25 typesetting
\linespread{1.0625}
\lineskiplimit=-2pt 
\topskip=0pt plus3pt

% Length
\setlength{\columnsep}{6.5mm}
\setlength{\leftskip}{0mm}
\setlength{\parskip}{0pt}

% Title
\RequirePackage{titling}
\setlength{\droptitle}{9.0mm}
\pretitle{\normalsize\color{jkasTitleColor}%
\raggedright\noindent\LARGE\sffamily\bfseries}
\posttitle{\par}
\preauthor{\vspace{5mm}\raggedright\noindent}
\postauthor{\par\vspace{4pt plus2pt minus1pt}}
\predate{\vspace{3mm}\raggedright\noindent\small\sffamily}
\postdate{}
\renewcommand{\maketitlehookc}{\small\sffamily\vspace{-3pt}%
\noindent$^\star$Corresponding Author: \corrauthor\par}

% subtitles
\usepackage{titlesec}
\titlelabel{\thetitle.~~}
\titleformat*{\section}{\large\sffamily\bfseries\color{jkasSectnColor}}
\titleformat*{\subsection}{\sffamily\bfseries\color{jkasSectnColor}}
\titleformat*{\subsubsection}{\sffamily\color{jkasSectnColor}}
\titlespacing*{\section}{\leftskip}{20pt plus5pt minus5pt}{3.25pt plus2pt minus1pt}
\titlespacing*{\subsection}{\leftskip}{15pt plus5pt minus5pt}{3.25pt plus2pt minus1pt}
\titlespacing*{\subsubsection}{\leftskip}{15pt plus5pt minus5pt}{3.25pt plus2pt minus1pt}
\titlespacing*{\paragraph}{0pt}{*0.5}{*1.5}

\renewenvironment{enumerate}%
  {\begin{list}{\arabic{enumi}.}%
     {\topsep=4pt plus2pt minus1pt
      \itemsep=4pt plus2pt minus1pt
      \parsep=0pt plus1pt
      \partopsep=0pt plus1pt
      \usecounter{enumi}}%
   }{\end{list}}
   
\renewenvironment{itemize}%
  {\begin{list}{$\bullet$}%
     {\topsep=4pt plus2pt minus1pt
      \itemsep=4pt plus2pt minus1pt
      \parsep=0pt plus1pt
      \partopsep=0pt plus1pt}%
   }{\end{list}}
   
\setlength{\leftmargini}{2em} % left margin in lists
\setlength{\leftmarginii}{2em} 
   
\def\acknowledgments{
  \section*{Acknowledgments}%
  \addcontentsline{toc}{section}{Acknowledgments}%
}

\RequirePackage[colorlinks,
                pdftex,
                breaklinks,
                linkcolor=jkasHyperColor,
                urlcolor=jkasHyperColor,
                anchorcolor=jkasHyperColor,
                menucolor=jkasHyperColor,
                citecolor=jkasHyperColor]{hyperref}

% \RequirePackage{authblk}
% Modify \author command of authblk package
\usepackage{orcidlink}
%%% Authblk Package %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\newcommand\Authfont{\normalfont}
\newcommand\Affilfont{\normalfont}
\newcommand\Authsep{, }
\newcommand\Authands{, and }
\newcommand\Authand{ and }
\newlength{\affilsep}\setlength{\affilsep}{1em}
\newlength{\@affilsep}
\newcounter{Maxaffil}\setcounter{Maxaffil}{2}

\ProcessOptions
\newcounter{authors}
\newcounter{affil}
\newif\ifnewaffil\newaffiltrue
\newcommand\AB@authnote[1]{\textsuperscript{\normalfont#1}}
\newcommand\AB@affilnote[1]{\textsuperscript{\normalfont#1}}
\providecommand\textsuperscript[1]{$^{#1}$}
\newcommand\AB@blk@and{\protect\Authfont\protect\AB@setsep}
\newcommand\AB@pand{\protect\and \protect\Authfont \protect\AB@setsep}
\@namedef{@sep1}{}
\@namedef{@sep2}{\Authand}
\newcommand\AB@affilsep{\protect\Affilfont}
\newcommand\AB@affilsepx{\protect\\\protect\Affilfont}
\newcommand\AB@setsep{\setlength{\@affilsep}{\affilsep}}
\newcommand\AB@resetsep{\setlength{\@affilsep}{\z@}}
\newcommand\AB@authlist{}
\newcommand\AB@affillist{}
\newcommand\AB@authors{}
\newcommand\AB@empty{}

\newcommand{\orcid}[2]{%
\mbox{#2\href{http://orcid.org/#1}{%
\@ifpackageloaded{orcidlink}{\hskip2pt\raisebox{-2pt}{\LARGE\orcidlink{#1}}}{}%
}}}

\xdef\AB@author{\noexpand\AB@blk@and\@author}
\renewcommand\author[3][]{%
  \ifnewaffil\addtocounter{affil}{1}%
    \edef\AB@thenote{\arabic{affil}}%
  \fi
  \if\relax#1\relax\def\AB@note{\AB@thenote}\else\def\AB@note{#1}%
    \setcounter{Maxaffil}{0}\fi
  \ifnum\value{authors}>1\relax
    \@namedef{@sep\number\c@authors}{\Authsep}\fi
  
  \addtocounter{authors}{1}%
  \begingroup
    \let\protect\@unexpandable@protect \let\and\AB@pand
    \def\thanks{\protect\thanks}\def\footnote{\protect\footnote}%
    
    \@temptokena=\expandafter{\AB@authors}%
    {\def\\{\protect\\[\@affilsep]\protect\Affilfont\protect\AB@resetsep}%
    % \xdef\AB@author{\AB@blk@and#2}
    \xdef\AB@author{\ifx\relax#3\relax{\AB@blk@and#2}\else{\AB@blk@and\orcid{#3}{#2}}\fi}%
    \ifnewaffil
      \gdef\AB@las{}%
      \gdef\AB@lasx{\protect\Authand}%
      \gdef\AB@as{}%
      \xdef\AB@authors{\the\@temptokena\AB@blk@and}%
    \else
      \xdef\AB@authors{\the\@temptokena\AB@as\AB@au@str}%
      \global\let\AB@las\AB@lasx
      \gdef\AB@lasx{\protect\Authands}%
      \gdef\AB@as{\Authsep}%
    \fi 
    % \gdef\AB@au@str{#2}}%
    \gdef\AB@au@str{\ifx\relax#3\relax#2\else\orcid{#3}{#2}\fi}}%
    
    \@temptokena=\expandafter{\AB@authlist}%
    \let\\=\authorcr
    \xdef\AB@authlist{\the\@temptokena%
      \protect\@nameuse{@sep\number\c@authors}%
      \protect\Authfont{%
        \ifx\relax#3\relax#2\else\orcid{#3}{#2}\fi
        \AB@authnote{\AB@note}%
      }%
    }%
  \endgroup
  \ifnum\value{authors}>2\relax\@namedef{@sep\number\c@authors}{\Authands}\fi
  \newaffilfalse
}

\newcommand\authorcr{\protect\\ \protect\Authfont \protect\AB@setsep}%
\newcommand\affil[2][]{%
  \newaffiltrue\let\AB@blk@and\AB@pand
  
  \if\relax#1\relax%
    \def\AB@note{\AB@thenote}%
  \else
    \def\AB@note{#1}%
    \setcounter{Maxaffil}{0}
  \fi
  
  \begingroup
    \let\protect\@unexpandable@protect
    \def\thanks{\protect\thanks}\def\footnote{\protect\footnote}%
    \@temptokena=\expandafter{\AB@authors}%
    {\def\\{\protect\\\protect\Affilfont}\xdef\AB@temp{#2}}%
    \xdef\AB@authors{\the\@temptokena\AB@las\AB@au@str%
      \protect\\[\affilsep]\protect\Affilfont\AB@temp}%
    \gdef\AB@las{}\gdef\AB@au@str{}%
    {\def\\{, \ignorespaces}\xdef\AB@temp{#2}}%
    \@temptokena=\expandafter{\AB@affillist}%
    \xdef\AB@affillist{\the\@temptokena \AB@affilsep
      \AB@affilnote{\AB@note}\protect\Affilfont\AB@temp}%
  \endgroup
  \let\AB@affilsep\AB@affilsepx
}

\def\@author{}
\renewcommand\@author{%
  \ifx\AB@affillist\AB@empty\AB@author\else%
    \ifnum\value{affil}>\value{Maxaffil}\def\rlap##1{##1}%
      \AB@authlist\\[\affilsep]\AB@affillist%
    \else\AB@authors\fi%
  \fi%
}

\let\AB@maketitle=\maketitle
\def\maketitle{%
{\renewenvironment{tabular}[2][]{\begin{center}}{\end{center}}\AB@maketitle}
}
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\renewcommand\Authfont{\hypersetup{urlcolor=black}\large\sffamily\bfseries}
\renewcommand\Affilfont{\color{jkasAffilColor}\small\mdseries}
\setlength{\affilsep}{4pt plus2pt minus1pt}


\renewenvironment{appendix}{\par
\def\@hangfrom##1{\setbox\@tempboxa\hbox{{##1}}%
      \hangindent \parindent\noindent\box\@tempboxa}
  \def\sectcounterend{.}
  \def\@seccntformat##1{\csname the##1\endcsname\sectcounterend{~~}}
  \setcounter{section}{0}%
  \setcounter{subsection}{0}%
  \renewcommand\thesection{\appendixname\ \@Alph\c@section}%
  \renewcommand\theHsection{\@Alph\c@section}%
  \renewcommand\thesubsection{\@Alph\c@section.\@arabic\c@subsection}%
  \renewcommand\theHsubsection{\@Alph\c@section.\@arabic\c@subsection}%
  \renewcommand\thesubsubsection{\thesubsection.\@arabic\c@subsubsection}%
  \renewcommand\theHsubsubsection{\thesubsection.\@arabic\c@subsubsection}%
% \renewcommand\sectionmarkformat{\appendixname\ \thesection}
  \setcounter{figure}{0}%
  \renewcommand\thefigure{\@Alph\c@section.\arabic{figure}}%
  \setcounter{table}{0}%
  \renewcommand\thetable{\@Alph\c@section.\arabic{table}}%
}

\let\oldtabular\tabular
\renewcommand{\tabular}{\small\oldtabular}
\usepackage{lscape}
\usepackage{booktabs}
\newcommand\tabnote[1]{\vspace{-0.7em}\footnotesize\parbox{\linewidth}{\vspace{0.7em}#1}}

\newenvironment{tablist}%
{\footnotesize\begin{list}{$^{\mathrm{\alph{enumi}}}$}%
  {\topsep=0.7em\itemsep=0em\parsep=0mm\partopsep=0mm\usecounter{enumi}}%
}{\end{list}\vskip-1.7em}


% Bibliography
\RequirePackage{natbib}
\bibliographystyle{aasjournal+jkas}
% \setlength{\bibhang}{\leftskip}
\bibpunct{(}{)}{;}{a}{}{,}
\renewcommand{\bibfont}{\small}
\renewcommand{\bibsep}{0pt plus1pt}
\renewcommand{\bibsection}{%
  \section*{References}%
  \addcontentsline{toc}{section}{References}%
}

% Hyperlink only the year part (not the author(s)) for citation
\makeatletter
% Patch case where name and year are separated by aysep
\patchcmd{\NAT@citex}
  {\@citea\NAT@hyper@{%
     \NAT@nmfmt{\NAT@nm}%
     \hyper@natlinkbreak{\NAT@aysep\NAT@spacechar}{\@citeb\@extra@b@citeb}%
     \NAT@date}}
  {\@citea\NAT@nmfmt{\NAT@nm}%
   \NAT@aysep\NAT@spacechar\NAT@hyper@{\NAT@date}}{}{}
% Patch case where name and year are separated by opening bracket
\patchcmd{\NAT@citex}
  {\@citea\NAT@hyper@{%
     \NAT@nmfmt{\NAT@nm}%
     \hyper@natlinkbreak{\NAT@spacechar\NAT@@open\if*#1*\else#1\NAT@spacechar\fi}%
       {\@citeb\@extra@b@citeb}%
     \NAT@date}}
  {\@citea\NAT@nmfmt{\NAT@nm}%
   \NAT@spacechar\NAT@@open\if*#1*\else#1\NAT@spacechar\fi\NAT@hyper@{\NAT@date}}
  {}{}
\makeatother


\RequirePackage{abstract}
\setlength{\absleftindent}{\leftskip}
\setlength{\absrightindent}{0.0mm}


\newcommand\email[1]{\textcolor{jkasTitleColor}{#1}}

\usepackage{caption}
\captionsetup{%
font=small,
format=plain,
labelsep=period,
singlelinecheck=off,
}
\captionsetup[table]{labelfont={bf}, justification=centering, skip=6pt}
\captionsetup[figure]{labelfont={bf}, skip=6pt, belowskip=-4pt}

\renewcommand{\abstractname}{{}\vspace{-14mm}}

\makeatletter
\renewcommand*\l@section{\@dottedtocline{1}{0em}{2em}}
\renewcommand*\l@subsection{\@dottedtocline{2}{2em}{2.75em}}
\renewcommand*\l@subsubsection{\@dottedtocline{3}{4.75em}{3.5em}}
\makeatother

\let\savenumberline\numberline
\def\numberline#1{\savenumberline{#1.}}

\makeatletter
\def\blfootnote{\gdef\@thefnmark{}\@footnotetext}
\makeatother

\renewcommand{\footnoterule}{%
  \kern -3pt
  \hrule width 84.25mm height 0.2pt
  \kern 2.8pt
}


\makeatletter
\renewcommand*{\@fnsymbol}[1]{\ensuremath{\ifcase#1\or\dagger\or\ddagger\or\S\or\P\or\parallel\or\sharp\or\flat\or\natural\else\@ctrerr\fi}}
\makeatother

\renewcommand{\thefootnote}{\bfseries\arabic{footnote}}

\makeatletter
\renewcommand\@makefntext[1]{\leftskip=0.9em\hskip-0.6em\@makefnmark#1}
\makeatother

\interfootnotelinepenalty=1000
\setlength{\parindent}{2em}

%%% ARTICLE HEAD: TITLE, AUTHORS, ABSTRACT, ETC. %%%%%%%%%%%%%%%%%%%%
\usepackage{lastpage}
\RequirePackage{fancyhdr, makecell}
\pagestyle{fancy}
\fancyhf{}
\renewcommand{\headrulewidth}{0.0pt}
\renewcommand{\footrulewidth}{0.5pt}

% Check last page
\newcommand\lastpage{999}
\makeatletter
\@ifpackageloaded{lastpage}%
{\renewcommand{\lastpage}{\pageref*{LastPage}}}%
{\renewcommand{\lastpage}{\endpage}}
\makeatother

% ADS Logo
\IfFileExists{jkas_files/ads_logo.pdf}%
{\newcommand\adslogo{\includegraphics[height=5mm]{jkas_files/ads_logo.pdf}}}%
{\newcommand\adslogo{\includegraphics[height=5mm]{ads_logo.pdf}}}
% JKAS Logo
\IfFileExists{jkas_files/KAS_logo_trans.png}%
{\newcommand\jkaslogo{\includegraphics[height=12mm]{jkas_files/KAS_logo_trans.png}}}%
{\newcommand\jkaslogo{\includegraphics[height=12mm]{KAS_logo_trans.png}}}


\fancypagestyle{plain}{%
  \fancyhf{}
  \renewcommand{\headrulewidth}{0.0pt}
  
  \fancyhead[L]{\fontfamily{ptm}\selectfont\sffamily\bfseries%
    \vspace{4mm}
    \textcolor{jkasHeaderColor}{\rule{\textwidth}{15mm}}
    \hspace{-\textwidth}
    \hypersetup{urlcolor=white}\href{http://jkas.kas.org/}{\color{white}%
      \raisebox{5mm}{%
        \makecell[l]{%
        {\vspace{-0.5mm}\;\,\LARGE\jkasacro}\\
        {\vspace{-0.5mm}\;\,\footnotesize\jkasname}}%
      }
    }\\
    {\small\sffamily\mdseries%
    \hypersetup{urlcolor=black}\href{https://ui.adsabs.harvard.edu/abs/\jkasdoi}{\raisebox{-2mm}{\adslogo}\ \jkasacro\ (\year), \textbf{\volume}, \issue, \beginpage\raisebox{0.1ex}{--}\lastpage}%
    }
  }
  \fancyhead[C]{\fontfamily{ptm}\selectfont\footnotesize\sffamily\bfseries\color{white}%
    \raisebox{1.5mm}{
      \makebox[0.82\textwidth][r]{%
        \makecell[r]{%
          \hypersetup{urlcolor=white}\urlstyle{sf}\url{http://jkas.kas.org}\\%
          eISSN: 2288-890X $\cdot$ pISSN: 1225-4614
        }
      }
    }\\
    \raisebox{\jkasrulethick}{\noindent\textcolor{jkasHeaderColor}{\rule{\linewidth}{\jkasrulethick}}}
  }
  \fancyhead[R]{\fontfamily{ptm}\selectfont\sffamily
    \raisebox{6mm}{%
      \makecell[r]{%
        \href{http://en.kas.org/}{%
          \jkaslogo\;\:%
        }
      }
    }\\
    {\small doi: \hypersetup{urlcolor=black}\href{https://doi.org/\jkasdoi}{\jkasdoi}}
  }

  \renewcommand{\footrulewidth}{0.5pt}
  \fancyfoot[L]{\footnotesize
    \copyright\ Published under \hypersetup{urlcolor=black}\href{https://creativecommons.org/licenses/by-sa/4.0/}{Creative Commons license CC BY-SA 4.0}%
  }
  \fancyfoot[R]{\small\sffamily\bfseries\color{jkasTitleColor}%
  \thepage%
  }
}
\fancyhf{}
\fancyhead[C]{\small\sffamily\bfseries\color{jkasTitleColor}%
\runningtitle
}
\fancyfoot[L]{\small\sffamily\bfseries\color{jkasTitleColor}%
\runningauthor
}
\fancyfoot[R]{\small\sffamily\bfseries\color{jkasTitleColor}%
\thepage
}


\def\jkashead{
\twocolumn[
\maketitle
\vspace*{2mm}
\begin{onecolabstract}
\normalsize
\vspace*{3mm}
\noindent{\large\sffamily\bfseries\color{jkasTitleColor} Abstract}\vspace*{2mm}\\
\abstracttext\vspace*{4mm}\\
\noindent{\sffamily\bfseries\color{jkasTitleColor} Keywords: }{\raggedright\keywords}\vspace*{3mm}\\
\noindent\textcolor{jkasHeaderColor}{\rule{\linewidth}{\jkasrulethick}}\\
\vspace*{3mm}
\end{onecolabstract}
]
\saythanks
}

%%% THE END %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\endinput

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Journal of the Korean Astronomical Society (JKAS)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
