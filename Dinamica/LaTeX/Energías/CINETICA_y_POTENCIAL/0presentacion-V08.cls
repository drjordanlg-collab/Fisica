\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{0presentacion-V08}[2026/11/25 v10.3]

\LoadClass[10pt,aspectratio=169]{beamer}

% ********************************************
% TIPO DE LETRA, IDIOMA Y MATEMÁTICAS
% ********************************************
\RequirePackage{etoolbox}
\RequirePackage{xparse}
\RequirePackage[T1]{fontenc}
\RequirePackage[spanish]{babel}
\decimalpoint

\RequirePackage[libertine]{newtxmath}
\RequirePackage[scaled=0.9,sfdefault]{roboto} 

\RequirePackage{siunitx}
\sisetup{
  per-mode = fraction,          
  fraction-function = {\tfrac},  
}

% Unidades personalizadas e inglesas
\DeclareSIUnit\rpm{rpm}
\DeclareSIUnit\rev{rev}
\DeclareSIUnit\mph{mph}
\DeclareSIUnit\inch{in}
\DeclareSIUnit\pie{ft}
\DeclareSIUnit\foot{ft}
\DeclareSIUnit\ft{ft}
\DeclareSIUnit\yard{yd}
\DeclareSIUnit\milla{mi}
\DeclareSIUnit\libra{lb}
\DeclareSIUnit\lb{lb}
\DeclareSIUnit\onza{oz}
\DeclareSIUnit\galon{gal}
\DeclareSIUnit{\ftps}{\ensuremath{\tfrac{\text{ft}}{\text{s}}}}
\DeclareSIUnit{\ftpss}{\ensuremath{\tfrac{\text{ft}}{\text{s}^2}}}

\RequirePackage[makeroom]{cancel}

% ********************************************
% GRÁFICOS, CONTENEDORES Y MAQUETACIÓN
% ********************************************
\RequirePackage{tikz}
\usetikzlibrary{calc}
\usetikzlibrary{angles, quotes}
\RequirePackage[many]{tcolorbox}

\RequirePackage{ragged2e}
\RequirePackage{multicol}
\setlength{\columnsep}{0.5cm}
\setlength{\columnseprule}{0.25pt}
\renewcommand{\columnseprulecolor}{\color[rgb]{0.9,0.9,0.9}}

\setlength{\parindent}{0em}
\setlength{\parskip}{0.8em}
\linespread{1}

% ********************************************
% CONFIGURACIÓN DEL TEMA BEAMER (BARRA LATERAL LIMPIA)
% ********************************************
\beamertemplatenavigationsymbolsempty 
\usetheme[width=1.5cm]{Berkeley}
\useinnertheme{circles}

% Eliminar la franja superior gruesa para ganar espacio vertical
\makeatletter
\beamer@headheight=0pt
\makeatother

% Eliminación de barra inferior y numeración romana en saltos de frame
\setbeamertemplate{footline}{}
\setbeamertemplate{frametitle continuation}{}

% Rediseño del título y subtítulo alineados entre la barra lateral y el borde derecho
\makeatletter
\setbeamertemplate{frametitle}{%
  \nointerlineskip%
  \begin{beamercolorbox}[wd=\dimexpr\paperwidth-1.5cm\relax,sep=0pt,leftskip=0.5cm,rightskip=0.4cm]{frametitle}%
    \vbox{}\vskip 10pt% Espacio superior garantizado
    {\usebeamerfont{frametitle}\insertframetitle\par}%
    \ifx\insertframesubtitle\@empty\else%
      \vskip 3pt% Separación entre título y subtítulo
      {\usebeamerfont{framesubtitle}\usebeamercolor[fg]{framesubtitle}\insertframesubtitle\par}%
    \fi%
    \vskip 10pt% Espacio inferior garantizado
  \end{beamercolorbox}%
  \vskip 0.3cm% Espacio antes del contenido de la diapositiva
}
\makeatother

% ********************************************
% PALETA DE COLORES OFICIAL UBUNTU (UNIFICADA CON WEB)
% ********************************************
\definecolor{UbuntuOrange}{HTML}{E95420}     % Naranja característico de Ubuntu
\definecolor{UbuntuOrangeSoft}{HTML}{FF8E66} % Naranja claro para acentos suaves
\definecolor{UbuntuAubergine}{HTML}{300A24}  % Berenjena oficial (idéntico a la web)
\definecolor{DarkAubergine}{HTML}{2C001E}    % Berenjena profundo para sombras/bordes
\definecolor{MidAubergine}{HTML}{5E2750}     % Berenjena medio para degradados y acentos
\definecolor{WarmGrey}{HTML}{AEA79F}         % Gris cálido Ubuntu
\definecolor{CoolGrey}{HTML}{333333}         % Gris carbón oscuro (texto y estructuras)
\definecolor{LightGrey}{HTML}{F7F7F7}        % Gris casi blanco para fondo de título
\definecolor{CiberMenta}{HTML}{0E8420}       % Verde Ubuntu para definiciones
\definecolor{RosaAlerta}{HTML}{C7162B}       % Rojo Ubuntu para alertas y respuestas

\definecolor{Negro}{HTML}{000000}
\definecolor{Blanco}{HTML}{FFFFFF}

% ----------------------------------------
% *** ROLES DE COLOR ***
% ----------------------------------------
\colorlet{ColorPrincipal}{MidAubergine}      % Tono base elegante (Berenjena medio)
\colorlet{ColorSecundario}{CoolGrey}         % Texto y estructuras fuertes
\colorlet{ColorDelTitulo}{UbuntuAubergine}   % Títulos limpios en las diapositivas

% Configuración de la Barra Lateral (Oscura estilo Ubuntu)
\colorlet{ColorBarra}{UbuntuAubergine}       % Fondo idéntico al contenedor web
\colorlet{ColorLetraBarra}{WarmGrey}         % Texto suave sobre oscuro
\colorlet{ColorSecciones}{UbuntuOrange}      % Sección activa resalta en Naranja Ubuntu
\colorlet{ColorSubSeccion}{Blanco}           % Subsecciones enfocadas en blanco puro
\colorlet{ColorAutorBarra}{Blanco}           % Datos del presentador
\colorlet{ColorTituloBarra}{WarmGrey}        % Título corto en barra

% Entornos y Bloques Didácticos
\colorlet{ColorDefinicion}{CiberMenta}       % Cuadro de definición técnico (Verde)
\colorlet{ColorEjercicio}{UbuntuOrange}      % Cuadro de ejercicio dinámico (Naranja)
\colorlet{ColorBloque}{MidAubergine}         % Cuadro general (Berenjena)
\colorlet{Rosa}{RosaAlerta}                  % Alertas y énfasis
\colorlet{AmarilloMiel}{UbuntuOrange}        % Viñetas secundarias

% ----------------------------------------
% Aplicación de colores globales
\setbeamercolor{background canvas}{bg=Blanco}
\setbeamercolor{normal text}{fg=CoolGrey}
\setbeamercolor{structure}{fg=ColorPrincipal}        
\setbeamercolor{section in toc}{fg=ColorSecundario}

\setbeamercolor{palette primary}{bg=ColorPrincipal,fg=Blanco}
\setbeamercolor{palette secondary}{bg=ColorSecundario,fg=Blanco}
\setbeamercolor{palette tertiary}{bg=ColorPrincipal,fg=Blanco}
\setbeamercolor{palette quaternary}{bg=ColorSecundario,fg=Blanco}

% Colores de la barra lateral (Invertidos para fondo oscuro)
\setbeamercolor{sidebar}{bg=ColorBarra}
\setbeamercolor{title in sidebar}{fg=ColorTituloBarra}
\setbeamercolor{author in sidebar}{fg=ColorAutorBarra}
\setbeamercolor{section in sidebar}{fg=ColorSecciones}
\setbeamercolor{section in sidebar shaded}{fg=WarmGrey!65!ColorBarra}
\setbeamercolor{subsection in sidebar}{fg=ColorSubSeccion}
\setbeamercolor{subsection in sidebar shaded}{fg=WarmGrey!45!ColorBarra}

% Colores del título de diapositiva (Fondo claro independiente de la barra)
\setbeamercolor{frametitle}{bg=LightGrey, fg=ColorDelTitulo}
\setbeamercolor{framesubtitle}{fg=ColorPrincipal}

% Colores de la portada
\setbeamercolor{title}{fg=UbuntuAubergine}
\setbeamercolor{subtitle}{fg=UbuntuOrange}
\setbeamercolor{author}{fg=CoolGrey}
\setbeamercolor{institute}{fg=MidAubergine}
\setbeamercolor{date}{fg=CoolGrey}

% ********************************************
% CONFIGURACIÓN DE LAS FUENTES
% ********************************************
\setbeamerfont{frametitle}{size=\large, series=\bfseries}
\setbeamerfont{framesubtitle}{size=\small, series=\normalfont}
\setbeamerfont{title}{size=\LARGE, series=\bfseries}
\setbeamerfont{subtitle}{size=\large, series=\normalfont}
\setbeamerfont{author}{size=\normalsize, series=\bfseries}
\setbeamerfont{institute}{size=\small, series=\normalfont}
\setbeamerfont{date}{size=\footnotesize, series=\normalfont}

% ********************************************
% PÁGINA DE PORTADA
% ********************************************
\setbeamertemplate{title page}{%
  \vbox{}
  \vfill
  \begin{beamercolorbox}[sep=0pt,left]{title page header}
    % Línea vertical decorativa bicolor (Berenjena + acento Naranja Ubuntu)
    \begin{tikzpicture}[remember picture, overlay]
      \fill[UbuntuAubergine] (0,0.4) rectangle (0.14,-3.2);
      \fill[UbuntuOrange] (0,0.4) rectangle (0.14,-0.5);
    \end{tikzpicture}%
    \hspace{0.5cm}%
    \begin{minipage}{0.88\textwidth}
      {\usebeamerfont{title}\usebeamercolor[fg]{title}\inserttitle\par}
      \ifx\insertsubtitle\@empty\else
        \vspace{0.3em}
        {\usebeamerfont{subtitle}\usebeamercolor[fg]{subtitle}\insertsubtitle\par}
      \fi
      \vspace{1.2em}
      {\usebeamerfont{author}\usebeamercolor[fg]{author}\insertauthor\par}
      \ifx\insertinstitute\@empty\else
        \vspace{0.2em}
        {\usebeamerfont{institute}\usebeamercolor[fg]{institute}\insertinstitute\par}
      \fi
      \ifx\insertdate\@empty\else
        \vspace{0.8em}
        {\usebeamerfont{date}\usebeamercolor[fg]{date}\insertdate\par}
      \fi
    \end{minipage}
  \end{beamercolorbox}
  \vfill
}

\newcommand{\hacerportada}{%
  \begin{frame}[plain]
    \titlepage
  \end{frame}
}

% ********************************************
% ENTORNOS MINIMALISTAS (Definición y Ejercicio)
% ********************************************
\newtcolorbox{definicion}[1][Definición]{%
  enhanced,
  blanker, 
  before skip=10pt,after skip=10pt,
  left=10pt, 
  borderline west={3pt}{0pt}{ColorDefinicion}, 
  title={\textbf{#1}},
  attach title to upper,
  after title={\quad}, 
  coltitle=ColorDefinicion,
  fonttitle=\bfseries
}

\newtcolorbox{ejercicio}[1][Ejercicio]{%
  enhanced,
  blanker,
  before skip=10pt,after skip=10pt,
  left=10pt,
  borderline west={3pt}{0pt}{ColorEjercicio},
  title={\textbf{#1}},
  attach title to upper,
  after title={\quad},
  coltitle=ColorEjercicio,
  fonttitle=\bfseries
}

% ********************************************
% REDEFINICIÓN DE BLOCK Y ALERTBLOCK (ESTILO MINIMALISTA)
% ********************************************
\setbeamertemplate{block begin}{%
  \begin{tcolorbox}[%
    enhanced,
    blanker,
    before skip=10pt, after skip=10pt,
    left=10pt,
    borderline west={3pt}{0pt}{ColorBloque},
    title={\textbf{\insertblocktitle}},
    attach title to upper,
    after title={\quad},
    coltitle=ColorBloque,
    fonttitle=\bfseries
  ]%
}
\setbeamertemplate{block end}{%
  \end{tcolorbox}%
}

\setbeamertemplate{block alerted begin}{%
  \begin{tcolorbox}[%
    enhanced,
    blanker,
    before skip=10pt, after skip=10pt,
    left=10pt,
    borderline west={3pt}{0pt}{RosaAlerta},
    title={\textbf{\insertblocktitle}},
    attach title to upper,
    after title={\quad},
    coltitle=RosaAlerta,
fonttitle=\bfseries
]%
}
\setbeamertemplate{block alerted end}{%
\end{tcolorbox}%
}
% ********************************************
% LISTAS Y ESPACIADO GLOBAL
% ********************************************
\setbeamertemplate{itemize item}{\small$\bullet$}
\setbeamertemplate{itemize subitem}{\footnotesize$\circ$}
\setbeamertemplate{itemize subsubitem}{$-$}
\setbeamercolor{itemize item}{fg=UbuntuOrange}
\setbeamercolor{itemize subitem}{fg=MidAubergine}
\setbeamercolor{itemize subsubitem}{fg=WarmGrey}
\setbeamercolor{description item}{fg=UbuntuOrange}
\setbeamertemplate{frame code}{%
\setlength{\parskip}{0.8em}%
}
\setbeamertemplate{itemize/enumerate body begin}{\vspace{0.3em}}
\setbeamertemplate{itemize/enumerate subbody begin}{\vspace{0.2em}}
\setbeamertemplate{itemize/enumerate subsubbody begin}{\vspace{0.2em}}
\makeatletter
\makeatletter
\patchcmd{\@listiii}{\leftmargin\leftmarginiii}{\leftmargin\leftmarginiii\labelwidth\leftmarginiii\advance\labelwidth-\labelsep}{}{}
\newcommand{\@minipagerestore}{\setlength{\parskip}{0.8em}}
\makeatother
\tcbset{
before upper={\setlength{\parskip}{0.8em}},
before lower={\setlength{\parskip}{0.8em}}
}
% **********************************
% Estilo personalizado para la caja de respuesta (Rojo Ubuntu unificado)
\newtcolorbox{cajarespuesta}{
colback=RosaAlerta!6!white,
colframe=RosaAlerta,
arc=4pt,
boxrule=1pt,
hbox,
center
}
\NewDocumentCommand{\respuesta}{ o m }{%
\IfValueTF{#1}{%
        \ifstrequal{#1}{c}{%
            \[ \textcolor{RosaAlerta}{#2} \]%
        }{%
\ifstrequal{#1}{box}{%
\begin{cajarespuesta}
$\displaystyle \textcolor{RosaAlerta!85!black}{#2}$
\end{cajarespuesta}%
}{%
$\textcolor{RosaAlerta}{#2}$%
}%
}%
}{%
$\textcolor{RosaAlerta}{#2}$%
}%
}
% ----------------------------------------
% Separador de sección (\parte)
\makeatletter
\NewDocumentCommand{\parte}{ O{} m +o }{%
\begingroup
\setbeamertemplate{sidebar left}{}
\setbeamertemplate{sidebar right}{}
\setbeamertemplate{headline}{}
\setbeamertemplate{footline}{}
\begin{frame}[plain, noframenumbering]
\hspace*{-\beamer@leftsidebar}%
\begin{minipage}{\paperwidth}
\centering
% 1. Título principal (#2)
{\Huge\bfseries\color{UbuntuAubergine} #2\par}
% 2. Subtítulo opcional (#1)
\if\relax\detokenize{#1}\relax
\else
\vspace{0.8em}
{\Large\color{MidAubergine} #1\par}
\fi
% 3. Línea divisoria en Naranja Ubuntu
\vspace{1.2em}
{\color{UbuntuOrange}\rule{0.75\paperwidth}{1.5pt}}\par
% 4. Mini resumen opcional (#3)
\IfValueT{#3}{%
\vspace{1.2em}
\begin{minipage}{0.75\paperwidth}
\raggedright
\small\color{CoolGrey}
#3
\end{minipage}\par
}
\end{minipage}
\end{frame}
\endgroup
}
\makeatother
% **************************************
\newcommand{\gracias}{
\section{Gracias}
\parte{Gracias}
\begin{frame}{Honestidad Académica y Créditos}
\begin{center}
\large\textbf{Nota del Profesor}
\end{center}
\vspace{0.3cm}
En este curso promovemos la honestidad intelectual y el uso ético de las herramientas tecnológicas.
\begin{block}{Colaboración en el Material Didáctico\\}
Este material de clase ha sido estructurado y diseñado por el profesor del curso, contando con el soporte y co-edición de la Inteligencia Artificial \textbf{Google Gemini (2026)} para la revisión de código \LaTeX, precisión conceptual y refinamiento de textos didácticos.
\end{block}
\vspace{0.5cm}
\begin{center}
\small\textit{``El que anda en integridad y hace justicia, y habla verdad en su corazón''\\ --- Salmos 15:2}
\end{center}
\end{frame}
\begin{frame}
\begin{center}
\includegraphics[width=4.5cm]{0saludo.png}

\vspace{0.3cm}

{\large\textbf{Bendiciones\ Larga Vida y Prosperidad}}
\vspace{0.4cm}
\begin{minipage}{0.82\textwidth}
\centering
\small\textit{``Hijo mío, no te olvides de mis enseñanzas; más bien, guarda en tu corazón mis mandamientos. Porque prolongarán tu vida muchos años y te traerán prosperidad.''\\ --- Proverbios 3:1-2 (NVI Castellana)}
\end{minipage}
\end{center}
\end{frame}
}
\newcommand{\portada}{
{
\usebackgroundtemplate{%
\includegraphics[width=\paperwidth,height=\paperheight]{0portada.png}%
}
\begin{frame}[plain]
\titlepage
\end{frame}
}
}
