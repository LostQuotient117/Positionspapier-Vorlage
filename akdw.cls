\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{akdw}[2004/13/07 v0.41, by Robert Tolksdorf, Berlin — überarbeitet 2025/08/11 (biblatex)]

% --- Optionen ---
\newif\iflnienglish \lnienglishfalse
\DeclareOption{english}{\lnienglishtrue}
\ProcessOptions\relax

% --- Basis ---
\LoadClass[12pt,a4paper,fleqn]{article}

% --- Sprachen ---
\RequirePackage[ngerman,english]{babel}
\AtBeginDocument{\iflnienglish\selectlanguage{english}\fi}

% --- Encoding / Fonts (pdfLaTeX-kompatibel Times-Look) ---
% Für echten System-Font „Times New Roman“ bitte XeLaTeX/LuaLaTeX + fontspec verwenden.
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
% Schluckt typische unsichtbare Zeichen aus Editoren
\DeclareUnicodeCharacter{FEFF}{}   % BOM
\DeclareUnicodeCharacter{200B}{}   % Zero-Width Space
\DeclareUnicodeCharacter{00A0}{~}  % NBSP -> geschütztes Leerzeichen
\RequirePackage{newtxtext}
\RequirePackage{newtxmath}

% --- Seitenlayout & Zeilenabstand gem. Vorgaben ---
\RequirePackage[margin=2.5cm,includefoot,heightrounded]{geometry}
\RequirePackage{setspace}
\setstretch{1.2}

% --- Trennungen möglichst begrenzen (max. 3 in Folge gewünscht) ---
\finalhyphendemerits=10000
\doublehyphendemerits=10000

% --- foreach-Umgebung für Abschnitte ---
\RequirePackage{pgffor} 

% --- Gleichungen 4 cm vom linken Rand (fleqn aktiv durch \LoadClass-Option) ---
\setlength{\mathindent}{4cm}

% --- Programmtexte (Listings) 4 cm vom linken Rand ---
\RequirePackage{listings}
\RequirePackage{listingsutf8}
\lstset{
  inputencoding=utf8,
  language=Java,
  keywordstyle=\bfseries,
  basewidth=5.5pt,
  xleftmargin=4cm
}

% --- Grafikunterstützung ---
\RequirePackage{graphicx}

% --- URLs ---
\PassOptionsToPackage{hyphens}{url}
\RequirePackage{url}

% --- Bibliographie: BIBLATEX (wie im alten Projekt) ---
%  -> In main.tex: \addbibresource{<dein>.bib} und am Ende \printbibliography
%  -> Kompilieren mit biber (latexmk erledigt das automatisch)
\RequirePackage[backend=biber,style=ieee]{biblatex}
\RequirePackage{csquotes}

% ------------------------------------------------------------
% Low-Level-Anpassungen
% ------------------------------------------------------------
\makeatletter

% Titelgestaltung gem. Vorgaben:
% Titel 16 pt fett zentriert, zwei Leerzeilen; Autoren 10 pt zentriert, zwei Leerzeilen
\renewcommand\maketitle{\par
  \begingroup
    \renewcommand\thefootnote{\@fnsymbol\c@footnote}%
    \def\@makefnmark{\rlap{\@textsuperscript{\normalfont\@thefnmark}}}%
    \long\def\@makefntext##1{\parindent 1em\noindent
            \hb@xt@1.8em{\hss\@textsuperscript{\normalfont\@thefnmark}}##1}%
    \if@twocolumn
      \ifnum \col@number=\@ne
        \@maketitle
      \else
        \twocolumn[\@maketitle]%%
      \fi
    \else
      \newpage
      \global\@topnum\z@   % Prevents figures from going at top of page.
      \@maketitle
    \fi
    \thispagestyle{plain}\@thanks
  \endgroup
  \setcounter{footnote}{0}%
  \global\let\thanks\relax
  \global\let\maketitle\relax
  \global\let\@maketitle\relax
  \global\let\@thanks\@empty
  \global\let\@author\@empty
  \global\let\@date\@empty
  \global\let\@title\@empty
  \global\let\title\relax
  \global\let\author\relax
  \global\let\date\relax
  \global\let\and\relax
}

\def\@maketitle{%%
  \newpage
  \null
  \vskip 2em%%
  \begin{center}%%
    {\fontsize{16}{19}\bfseries\selectfont \@title\par}%% Titel
    \vskip 2\baselineskip%% zwei Leerzeilen
    {\fontsize{10}{12}\selectfont
      \lineskip .5em%%
      \begin{tabular}[t]{c}%%
        \@author
      \end{tabular}\par}%% Autoren 10pt, zentriert
    \vskip 2\baselineskip%% zwei Leerzeilen
  \end{center}%%
  \par
}

% Abstract-Umgebung (10 pt einspaltig, Bezeichner sprachabhängig)
\addto\captionsngerman{\renewcommand{\abstractname}{Zusammenfassung}}
\addto\captionsenglish{\renewcommand{\abstractname}{Abstract}}
\renewenvironment*{abstract}{%
  \fontsize{10}{12}\selectfont
  \quotation\noindent{\bfseries \abstractname: }%
}{\endquotation}

% Überschriften: 1. Ebene 14 pt fett, 2. Ebene 12 pt fett, linksbündig, ohne Einrückung
\renewcommand{\section}{\@startsection{section}{1}{\z@}%
  {2\baselineskip}{\baselineskip}{\fontsize{14}{17}\bfseries\selectfont}}
\renewcommand{\subsection}{\@startsection{subsection}{2}{\z@}%
  {2\baselineskip}{\baselineskip}{\fontsize{12}{14}\bfseries\selectfont}}

% Bildunterschriften: 10 pt, zentriert unter der Abbildung
\long\def\@makecaption#1#2{%
  \vskip\abovecaptionskip
  {\fontsize{10}{12}\selectfont
   \sbox\@tempboxa{#1: #2}%
   \ifdim \wd\@tempboxa >\hsize
     #1: #2\par
   \else
     \global \@minipagefalse
     \hb@xt@\hsize{\hfil\box\@tempboxa\hfil}%
   \fi}
  \vskip\belowcaptionskip}

% Fußnoten: Linie 5 cm, Text 10 pt
\renewcommand\footnoterule{\kern-3\p@\hrule\@width5cm\kern2.6\p@}
\renewcommand\@makefntext[1]{%
    \parindent 1em% 
    \noindent
    \hb@xt@1.8em{\hss\@makefnmark}{\fontsize{10}{12}\selectfont#1}}

% Nummerierung der Abbildungen nach Abschnitt
\@addtoreset{figure}{section}
\renewcommand\thefigure{\arabic{section}.\arabic{figure}}

\makeatother

% Absatzeinzug/-abstand gem. Vorlage (keine Einrückung, kleiner Abstand)
\parindent0pt
\parskip 1ex
