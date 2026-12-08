# Algebra: Chapter 0

LaTeX workspace for working through a math book, with exercises, solutions,
proofs, and scratch notes. The included exercise is only a formatting example;
replace it with your own work.

## Install the tools

On Ubuntu / Debian, including Ubuntu under WSL:

```bash
sudo apt update
sudo apt install make latexmk texlive-latex-extra texlive-fonts-recommended texlive-pictures lmodern
```

These packages provide pdfLaTeX, the math and diagram packages, and `latexmk`,
which runs LaTeX as many times as needed to resolve references and the contents.
No Python, Node, or project-specific package installation is needed.

## Compile

Run commands from the repository root:

```bash
make                 # Compile to build/main.pdf
make watch           # Recompile when a source file changes; Ctrl-C stops it
make clean           # Remove auxiliary files, keeping the PDF
make cleanall        # Remove generated files, including the PDF
```

To build without Make:

```bash
latexmk main.tex
```

Open `build/main.pdf` in your PDF viewer. On desktop Linux:

```bash
xdg-open build/main.pdf
```

For live preview, keep the PDF open in a viewer that reloads changed files while
`make watch` runs. The watch command does not launch a viewer automatically.

Compilation stops on LaTeX errors. The terminal reports the source file and line;
the full log is in `build/main.log`. All generated files are ignored by Git.

## Where to write

| File | Purpose |
| --- | --- |
| `main.tex` | Title, contents, and list of chapter files |
| `preamble.tex` | Packages, theorem environments, and reusable notation |
| `chapters/01-sets.tex` | First chapter's exercises and scratch work |
| `.latexmkrc` | PDF engine, build directory, and editor synchronization |
| `Makefile` | Short build, watch, and cleanup commands |

Add exercises to the chapter file using this template. The optional heading is
the book's reference; it is not generated from this document's section numbers.

```latex
\begin{exercise}[I.1.1]
Write or summarize the problem here.
\end{exercise}

\begin{solution}
Write your solution here. Inline mathematics goes in $...$.
\[
    f\colon A\to B
\]
\end{solution}
```

Use `proof` instead of `solution` when you want the heading "Proof".
`theorem`, `lemma`, `proposition`, `corollary`, `definition`, and `remark`
environments are also available. The numbered environments share a counter
within each section.

For another chapter, create a file such as `chapters/02-groups.tex`, start it with
`\section{Groups}`, and add `\input{chapters/02-groups}` before
`\end{document}` in `main.tex`.

Chapter files already contain a `% !TeX root` comment so compatible editors know
to compile `main.tex`. New chapter files should start with:

```latex
% !TeX root = ../main.tex
```

## Included math tools

| Package | Use |
| --- | --- |
| `mathtools` (includes `amsmath`) | Aligned equations, matrices, cases, and mathematical layout |
| `amssymb` | Additional mathematical symbols and blackboard bold |
| `amsthm` | Theorems, exercises, and proofs with an end-of-proof square |
| `tikz-cd` | Commutative diagrams; see the chapter file for an example |
| `enumitem` | Lists of parts such as `\begin{enumerate}[label=(\alph*)]` |
| `hyperref` | Clickable contents and references |

Common notation is defined in `preamble.tex`: `\N`, `\Z`, `\Q`, `\R`, `\C`,
`\id`, `\im`, `\Hom`, `\End`, and `\Aut`. Use `\set{...}`, `\abs{...}`, and
`\norm{...}` for delimiters; their starred forms, such as `\norm*{...}`, scale
the delimiters to fit their contents. Add your own notation in that file as you go.

Package documentation is available through `texdoc mathtools`, `texdoc amsthm`,
and `texdoc tikz-cd`. See also the [latexmk documentation](https://ctan.org/pkg/latexmk).
