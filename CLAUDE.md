# Claude Instructions for Resume_Jinyeop_v2

## LaTeX Compilation Rules

**IMPORTANT**: When compiling LaTeX files in this project:

1. **Always use `./compile.sh`** to compile all resumes
2. **Never run `xelatex` directly** - this creates auxiliary files in the root directory
3. The compile script outputs auxiliary files to `build/` and moves PDFs to root

Example:
```bash
cd /Users/jysong/Desktop/Local_Gits/Resume_Jinyeop_v2
./compile.sh
```

## Canonical Resume Versions

Maintain exactly these four versions (all listed in `compile.sh`):

- `Resume_full.tex` — complete academic CV (copied to `Resume_Jinyeop.pdf` as the default resume)
- `Resume_coreAI.tex` — tailored: LLM agents, RL, core AI research
- `Resume_AI4Science.tex` — tailored: AI for science / biology
- `Resume_greencard.tex` — immigration (full publications, patents, H1B-style career section)

Do not add new one-off variants in root; retired versions live in `deprecated/`. The website (`Jinyeop3110.github.io/cv.md`) links `Resume_full.pdf`, `Resume_coreAI.pdf`, and `Resume_AI4Science.pdf` — copy fresh PDFs to its `assets/pdf/` after recompiling.

## Project Structure

- `*.tex` files in root are the main resume files
- `resume/` contains modular sections (Publications, Skills, etc.)
- `build/` contains auxiliary LaTeX files (ignored by git)
- `fonts/` contains custom fonts

## Publication Format Rules

When adding or editing publications, follow this standardized format:

### Citation Format
```
Authors. ``Title'' \textit{Venue} (Year). \href{URL}{\textcolor{link}{[Link]}}
```

### Venue + Year Patterns

| Type | Format | Example |
|------|--------|---------|
| **Published (conference)** | `\textit{Venue Year}` | `\textit{ICML 2025, Spotlight}` |
| **Published (journal)** | `\textit{Journal}, Year.` | `\textit{TMLR}, 2024.` |
| **Under Review** | `\textit{Under Review} (Year).` | `\textit{Under Review} (2026).` |
| **arXiv preprint** | `\textit{arXiv preprint} (Year).` | `\textit{arXiv preprint} (2025).` |
| **bioRxiv preprint** | `\textit{bioRxiv} (Year).` | `\textit{bioRxiv} (2026).` |
| **Workshop** | `\textit{Conference Year, Workshop Name}.` | `\textit{NeurIPS 2025, AI4Science Workshops}.` |

### Selected Publications
- Use `\newline \textit{\textcolor{cyan}{$\hookrightarrow$ Description}}` for selected/highlighted publications
- Keep descriptions concise (one line)

### Author Formatting
- Bold your name: `\textbf{Song, J.}`
- Co-first authors: add a superscript dagger marker, e.g. `\textbf{Song, J.$^{\dagger}$}` or `Doe, A.$^{\dagger}$`
- Do not add a marker when there is a single first author.
- Use `\&` before last author
- Add or preserve a short legend near the publication list when markers appear, e.g. `$\dagger$ denotes co-first authors.`

### Link Labels
- `[PDF]` for direct PDF links
- `[Link]` for paper landing pages
- `[bioRxiv]` or `[Preprint]` for preprint servers
