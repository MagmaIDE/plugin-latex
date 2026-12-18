# Pure-Janet JetBrains-style language intelligence for latex.

(def- latex-keywords ["\documentclass" "\usepackage" "\begin" "\end" "\section" "\subsection" "\subsubsection" "\paragraph" "\label" "\ref" "\cite" "\textbf" "\textit" "\emph" "\item" "\caption" "\includegraphics" "\newcommand" "\renewcommand"])
(def- latex-stdlib ["\begin{document}" "\end{document}" "\begin{figure}" "\begin{equation}" "\begin{itemize}"])
(def- latex-symbol-rules [["\section{" "module"] ["\subsection{" "module"] ["\newcommand{" "function"]])
(def- latex-import-prefixes ["\usepackage{" "\input{" "\include{"])

(lang-intel/define "latex"
  {:keywords latex-keywords
    :completions (janet-intel/context-completions "latex" latex-stdlib)
    :formatter (fn [text &] (janet-format/clean text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "latex" buf path text latex-symbol-rules latex-import-prefixes))
    :hover (janet-intel/hover-with-ast "latex")
    :inspections [(janet-intel/todo-inspection "latex")
                  (janet-intel/trailing-ws-inspection "latex")]
    :intentions [(janet-intel/flip-eq-intention "latex")
                 (janet-intel/doc-comment-intention "latex" "%")]})
