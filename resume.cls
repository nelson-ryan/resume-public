\ProvidesClass{resume}
\NeedsTeXFormat{LaTeX2e}

\LoadClass{article}
\pagestyle{empty} %
\usepackage[vmargin=0.5in, hmargin=0.5in]{geometry}

\usepackage{fontawesome5}

\usepackage{fontspec}
\setmainfont{Scope One}[
    Scale = 0.8, ItalicFont = *, ItalicFeatures = {FakeSlant = 0.2}
]
\setsansfont{Raleway}[BoldFont = *-Medium]
\newfontfamily{\ralewaythin}{Raleway Light}[Ligatures=TeX]

\usepackage{xcolor}
\usepackage[document]{ragged2e} %
\usepackage[none]{hyphenat} %
\usepackage{tikz} %
\usepackage{titlesec} %
\usepackage{parskip}
\usepackage[pdfpagemode=UseNone]{hyperref}
\hypersetup{hidelinks}

\titleformat{\section}%
            {\sffamily\large\scshape\bfseries} %
            {} %
            {0em} %
            {\scalebox{1.3}[1]} %
\titlespacing{\section}
            {0em} %
            {5ex} %
            {1ex} %
\titleformat{\subsection}{}{}{0em}{\scshape\bfseries\textsf}
\titlespacing{\subsection}{0em}{2ex}{0em}


\usepackage[en-US]{datetime2}
\DTMnewdatestyle{monthtoyear}{
    \renewcommand{\DTMdisplaydate}[4]{\DTMenglishshortmonthname{##2} \number##1}
    \renewcommand{\DTMDisplaydate}{\DTMdisplaydate}
}
\DTMnewdatestyle{yearonly}{
    \renewcommand{\DTMdisplaydate}[4]{\oldstylenums{\number##1}}
}


\newcommand{\resumename}{Ryan Nelson}
\newcommand{\contactemail}{ryan@nelsonr.dev}
\newcommand{\github}{nelson-ryan}

\newcommand{\namecontactheader}{
    \begin{minipage}{.5\textwidth} %
        \huge\scshape{\scalebox{1.8}[1]{\textsf{\resumename}}}
    \end{minipage}
    \hfill
    \begin{minipage}{.40\textwidth}
        \footnotesize
        \href{mailto:\contactemail}{
            \scalebox{.8}\faEnvelope \space \textsf\contactemail
        }
        \hfill
        \href{https://www.github.com/\github}{\faGithub \space \textsf{\github}}
        \\
        \href{https://nelsonr.dev}{\faGlobe \space \textsf{nelsonr.dev}}
        \hfill
        \href{https://www.linkedin.com/in/ryan-nelson-b3245750}{
            \faLinkedin \space \textsf{\oldstylenums{ryan-nelson-b3245750}}
        }
    \end{minipage}
    \vspace{1ex} \hrule \vspace{1ex}
}


\newenvironment{experienceitem}[8]{ %
    \vspace{1ex}
    \begin{minipage}[t]{0.195\textwidth}
        \vspace{-\topskip}
        {\footnotesize\textsf{
            \DTMdisplaydate{#2}{#3}{#4}{}--\DTMdisplaydate{#5}{#6}{#7}{}}
        }
    \end{minipage}
    \hfill
    \begin{minipage}[t]{0.8\textwidth}
        \vspace{-\topskip}
        {\scshape\textsf{#1}}\\
        {#8}
    \end{minipage}
    }

\definecolor{grey}{HTML}{505050}


