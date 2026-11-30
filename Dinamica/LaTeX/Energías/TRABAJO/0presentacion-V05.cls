\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{0presentacion-V05}[2026/11/08 v10.2]

\LoadClass[10pt,aspectratio=169]{beamer}

% ********************************************
% TIPO DE LETRA, IDIOMA Y MATEMÁTICAS
% ********************************************
\RequirePackage{etoolbox}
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

% Rediseño del título para respetar la barra lateral y dar aire vertical
%\setbeamertemplate{frametitle}{%
%  \begin{beamercolorbox}[wd=\textwidth,ht=2.5ex,dp=1.1ex,leftskip=0.3cm,rightskip=0.3cm]{frametitle}%
%    \usebeamerfont{frametitle}\insertframetitle%
%  \end{beamercolorbox}%
%  \vspace{0.4cm}%
%}

% Rediseño del título y subtítulo pegados a la barra lateral y al borde superior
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



% Fuentes y colores de título y subtítulo
\setbeamerfont{frametitle}{size=\large, series=\bfseries}
\setbeamerfont{framesubtitle}{size=\small, series=\normalfont}
% Colores del título de diapositiva
\setbeamercolor{frametitle}{bg=ColorBarra, fg=ColorDelTitulo}
\setbeamercolor{framesubtitle}{fg=GrafitoMedio}



% ********************************************
% PORTADA PERSONALIZADA (MINIMALISTA Y MODERNA)
% ********************************************
\setbeamerfont{title}{size=\LARGE, series=\bfseries}
\setbeamerfont{subtitle}{size=\large, series=\normalfont}
\setbeamerfont{author}{size=\normalsize, series=\bfseries}
\setbeamerfont{institute}{size=\small, series=\normalfont}
\setbeamerfont{date}{size=\footnotesize, series=\normalfont}

\setbeamercolor{title}{fg=ColorSecundario}
\setbeamercolor{subtitle}{fg=ColorPrincipal}
\setbeamercolor{author}{fg=ColorSecundario}
\setbeamercolor{institute}{fg=GrafitoMedio}
\setbeamercolor{date}{fg=GrafitoMedio}

\setbeamertemplate{title page}{%
  \vbox{}
  \vfill
  \begin{beamercolorbox}[sep=0pt,left]{title page header}
    % Línea vertical decorativa con tu color principal
    \begin{tikzpicture}[remember picture, overlay]
      \fill[ColorPrincipal] (0,0.4) rectangle (0.14,-3.2);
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

% Comando práctico para generar la portada sin barra lateral
\newcommand{\hacerportada}{%
  \begin{frame}[plain]
    \titlepage
  \end{frame}
}

% ********************************************
% PALETA DE COLORES
% https://coolors.co/
% ********************************************
\definecolor{AzulFuerte}{HTML}{4c7185}   
\definecolor{AzulClaro}{HTML}{78b8d1}    
\definecolor{AzulGrisaseo}{HTML}{405F70}
\definecolor{AzulPetrol}{HTML}{2980B9}
% -----    
\definecolor{Vino}{HTML}{854653}
\definecolor{VinoOscuro}{HTML}{3A1E31}
% -----
\definecolor{Naranja}{HTML}{E67E22}
\definecolor{NaranjaEnergia}{HTML}{E67E22}
% -----
\definecolor{GrafitoOscuro}{HTML}{2C3E50}
\definecolor{GrafitoMedio}{HTML}{34495E}
\definecolor{GrisFondo}{HTML}{F5F7F8}
% -----
\definecolor{CiberMenta}{HTML}{16A085}
\definecolor{GrisSuave}{HTML}{BDC3C7}
% -----
\definecolor{Rosa}{HTML}{FF0080}
% -----
\definecolor{AmarilloMiel}{HTML}{A98307}
\definecolor{AmarilloPalido}{HTML}{F7F6A3}
% -----
\definecolor{TropicalTeal}{HTML}{51a3a3}
\definecolor{MauveShadow}{HTML}{75485e}
\definecolor{GoldenApricot}{HTML}{cb904d}
\definecolor{GoldenSand}{HTML}{dfcc74}
\definecolor{LimeCream}{HTML}{c3e991}
% -----
\definecolor{Negro}{HTML}{000000}
\definecolor{Blanco}{HTML}{FFFFFF}
% ----------------------------------------
% *** ROLES DE COLOR ***
% ----------------------------------------
\colorlet{ColorPrincipal}{AzulGrisaseo}   % Tono base serio y sofisticado
\colorlet{ColorSecundario}{GrafitoOscuro} % Texto y estructuras fuertes
\colorlet{ColorDelTitulo}{AzulFuerte}     % Títulos limpios en las diapositivas

% Configuración de la Barra Lateral
\colorlet{ColorBarra}{GrisFondo}          % Fondo claro y limpio, descansa la vista
\colorlet{ColorLetraBarra}{GrafitoMedio}  % Texto legible pero suave
\colorlet{ColorSecciones}{CiberMenta}      % Sección activa resalta en un verde tecnológico
\colorlet{ColorOtrasSecciones}{GrafitoMedio!40!ColorBarra} % Secciones inactivas sutiles
\colorlet{ColorSubSeccion}{AzulPetrol}    % Subsecciones enfocadas
\colorlet{ColorAutorBarra}{GrafitoOscuro} % Datos del presentador
\colorlet{ColorTituloBarra}{GrafitoMedio} % Título corto en barra

% Entornos y Bloques Didácticos
\colorlet{ColorDefinicion}{TropicalTeal}  % Cuadro de definición amigable pero técnico
\colorlet{ColorEjercicio}{NaranjaEnergia} % Cuadro de ejercicio dinámico que llama a la acción

% ----------------------------------------
% Aplicación de colores globales
\setbeamercolor{background canvas}{bg=white}
\setbeamercolor{normal text}{fg=GrafitoOscuro}
\setbeamercolor{structure}{fg=ColorPrincipal}        
\setbeamercolor{section in toc}{fg=ColorSecundario}

\setbeamercolor{palette primary}{bg=ColorPrincipal,fg=white}
\setbeamercolor{palette secondary}{bg=ColorSecundario,fg=white}
\setbeamercolor{palette tertiary}{bg=ColorPrincipal,fg=white}
\setbeamercolor{palette quaternary}{bg=ColorSecundario,fg=white}

% Colores de la barra lateral
\setbeamercolor{sidebar}{bg=ColorBarra}
\setbeamercolor{title in sidebar}{fg=ColorTituloBarra}
\setbeamercolor{author in sidebar}{fg=ColorAutorBarra}
\setbeamercolor{section in sidebar}{fg=ColorSecciones}
\setbeamercolor{section in sidebar shaded}{fg=ColorSecciones!35!ColorBarra}
\setbeamercolor{subsection in sidebar}{fg=ColorSubSeccion}
\setbeamercolor{subsection in sidebar shaded}{fg=ColorSubSeccion!15!ColorBarra}

% Colores del título de diapositiva
%\setbeamercolor{frametitle}{bg=GrisFondo, fg=ColorSecundario}
%\setbeamercolor{frametitle}{bg=white, fg=ColorDelTitulo}
%\setbeamercolor{framesubtitle}{fg=ColorPrincipal}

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

% 1. 
\setbeamertemplate{block begin}{%
  \begin{tcolorbox}[%
    enhanced,
    blanker,
    before skip=10pt, after skip=10pt,
    left=10pt,
    borderline west={3pt}{0pt}{ColorPrincipal},
    title={\textbf{\insertblocktitle}},
    attach title to upper,
    after title={\quad},
    coltitle=ColorPrincipal,
    fonttitle=\bfseries
  ]%
}
\setbeamertemplate{block end}{%
  \end{tcolorbox}%
}

% 2. 
\setbeamertemplate{block alerted begin}{%
  \begin{tcolorbox}[%
    enhanced,
    blanker,
    before skip=10pt, after skip=10pt,
    left=10pt,
    borderline west={3pt}{0pt}{Rosa},
    title={\textbf{\insertblocktitle}},
    attach title to upper,
    after title={\quad},
    coltitle=Rosa,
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

\setbeamercolor{itemize item}{fg=Rosa}
\setbeamercolor{itemize subitem}{fg=AmarilloMiel}
\setbeamercolor{itemize subsubitem}{fg=GrafitoMedio}

\setbeamertemplate{frame code}{%
  \setlength{\parskip}{0.8em}%
}

\setbeamertemplate{itemize/enumerate body begin}{\vspace{0.3em}}
\setbeamertemplate{itemize/enumerate subbody begin}{\vspace{0.2em}}
\setbeamertemplate{itemize/enumerate subsubbody begin}{\vspace{0.2em}}

\makeatletter
\patchcmd{\@listiii}{\leftmargin\leftmarginiii}{\leftmargin\leftmarginiii\labelwidth\leftmarginiii\advance\labelwidth-\labelsep}{}{}
\newcommand{\@minipagerestore}{\setlength{\parskip}{0.8em}}
\makeatother

\tcbset{
  before upper={\setlength{\parskip}{0.8em}},
  before lower={\setlength{\parskip}{0.8em}}
}

\setbeamertemplate{description item}{\hspace{0.2em}\bfseries\insertdescriptionitem}

% **********************************
% Estilo personalizado para la caja de respuesta
\newtcolorbox{cajarespuesta}{
    colback=red!5!white,     % Fondo rojo muy suave (5%)
    colframe=red!75!black,   % Borde rojo oscuro elegante
    arc=4pt,                 % Esquinas ligeramente redondeadas
    boxrule=1pt,             % Grosor del borde
    hbox,                    % Ajusta el ancho exactamente al tamaño de la fórmula
    center                   % Centra la caja en la diapositiva
}

\NewDocumentCommand{\respuesta}{ o m }{%
    \IfValueTF{#1}{%
        \ifstrequal{#1}{c}{%
            \[ \textcolor{red}{#2} \]%
        }{%
            \ifstrequal{#1}{box}{%
                \begin{cajarespuesta}
                    $\displaystyle \textcolor{red!80!black}{#2}$
                \end{cajarespuesta}%
            }{%
                $\textcolor{red}{#2}$%
            }%
        }%
    }{%
        $\textcolor{red}{#2}$%
    }%
}

% ----------------------------------------
% Asegúrate de tener \RequirePackage{xparse} al inicio de tu .cls

% ----------------------------------------
\makeatletter
% Sintaxis: \parte[subtítulo opcional]{Título obligatorio}[resumen opcional]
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
        {\Huge\bfseries\color{structure.fg} #2\par}
        
        % 2. Subtítulo opcional (#1)
        \if\relax\detokenize{#1}\relax
          % Si no hay subtítulo, no hace nada
        \else
          \vspace{0.8em}
          {\Large\color{structure.fg!75} #1\par}
        \fi

        % 3. Línea divisoria (siempre visible)
        \vspace{1.2em}
        {\color{structure.fg!30}\rule{0.75\paperwidth}{0.8pt}}\par

        % 4. Mini resumen opcional (#3)
        \IfValueT{#3}{%
          \vspace{1.2em}
          \begin{minipage}{0.75\paperwidth}
            \raggedright
            \small\color{structure.fg!85}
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
  {\large\textbf{Bendiciones\\ Larga Vida y Prosperidad}}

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
  % Definimos la plantilla de fondo solo para este grupo
  \usebackgroundtemplate{%
    \includegraphics[width=\paperwidth,height=\paperheight]{0portada.png}%
  }
  
  % [plain] elimina la barra de navegación y los pies de página en esta diapositiva
  \begin{frame}[plain]
    \titlepage
  \end{frame}
}
}


% *******************************************
% COMANDOS
% \respuesta[]{}
% \gracias
% \begin{definicion}
% \begin{ejercicio}
% \parte{Título}
% \parte{Título}[Resumen]
% \parte[subtítulo]{Título}{Resumen}