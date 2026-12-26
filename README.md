# Algebra: Chapter 0

LaTeX workspace for Paolo Aluffi's *Algebra: Chapter 0*. It contains all
**1,121 exercise statements in 63 sections across Chapters I–IX**, with the book's
exercise numbering, supplied hints, cross-references, and exercise footnotes.
Statements were transcribed from the user-supplied AMS PDF (2009, with subsequent
corrections). Chapter prose and worked examples are not included.

The 11 existing solution bodies are preserved. New exercises have commented-out
solution environments ready to use; no new solutions have been added. The existing
section-of-`pi_A` solution is correctly filed under I.2.6 rather than the duplicate
I.2.4 heading.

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

Each book chapter has a wrapper in `chapters/`, and each section has its own file.
See [EXERCISES.md](EXERCISES.md) for the full section-to-file mapping and counts.

| File | Purpose |
| --- | --- |
| `main.tex` | Title, contents, and the nine chapter inputs |
| `preamble.tex` | Packages, theorem environments, and reusable notation |
| `chapters/01-sets.tex` | I.1: Naive set theory, including your existing solutions |
| `chapters/02-functions.tex` | I.2: Functions between sets, including your existing solutions |
| `chapters/<chapter>/<section>.tex` | Remaining exercise sections |
| `book-layout.tex` | Editable text and vector layout helpers for complex notation |
| `exercise-index.json` | Every exercise's chapter, section, source pages, and TeX file |
| `Makefile` | Build, watch, and cleanup commands |

Find the exercise you want in its section file and uncomment the solution block
immediately after it:

```latex
\begin{exercise}[3.2]
If $A$ is a finite set, how large is $\End_{\mathsf{Set}}(A)$?
\end{exercise}

\begin{solution}
Write your solution here.
\end{solution}
```

The optional exercise heading is the book's section-and-problem reference;
chapter headings distinguish repeated numbers such as I.1.1 and II.1.1.
Existing filenames for the first two sections remain unchanged.

Chapter I is written in conventional LaTeX, including lists and `tikz-cd`
diagrams. Later chapters use ordinary prose and inline math where possible, with
`\bookbox`, `\bookrun`, and `\bookpath` for formulas, matrices, and diagrams whose
original two-dimensional structure needs explicit placement. These helpers contain
editable TeX text in standard fonts and TikZ paths, not screenshots or embedded
PDF pages. Compilation does not require the source book or Python.

For a layout helper, text is the final argument of `\bookrun`; its other arguments
are the font, font size, and position. You can replace an entire helper with
ordinary LaTeX as you edit a statement. The full document builds successfully;
the automated transcription in later chapters has been spot-checked, rather than
proofread line by line, so compare complex notation with the book as you reach it.

Use `proof` instead of `solution` for the heading "Proof". Theorem, lemma,
proposition, corollary, definition, and remark environments are also available.

## Included math tools

| Package | Use |
| --- | --- |
| `mathtools` (includes `amsmath`) | Aligned equations, matrices, cases, and mathematical layout |
| `amssymb` | Additional mathematical symbols and blackboard bold |
| `amsthm` | Theorems, exercises, and proofs with an end-of-proof square |
| `tikz-cd` | Commutative diagrams and editable vector paths |
| `enumitem` | Lists of parts such as `\begin{enumerate}[label=(\alph*)]` |
| `hyperref` | Clickable contents and references |

Common notation is defined in `preamble.tex`: `\N`, `\Z`, `\Q`, `\R`, `\C`,
`\id`, `\im`, `\Hom`, `\End`, and `\Aut`. Use `\set{...}`, `\abs{...}`, and
`\norm{...}` for delimiters; their starred forms, such as `\norm*{...}`, scale
the delimiters to fit their contents. Add your own notation in that file as you go.

Package documentation is available through `texdoc mathtools`, `texdoc amsthm`,
and `texdoc tikz-cd`. See also the [latexmk documentation](https://ctan.org/pkg/latexmk).
