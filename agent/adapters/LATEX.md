# LaTeX Adapter — GSD Enhancement

> Everything in this file is optional. For canonical rules, see PROJECT_RULES.md.

## Overview
This adapter optimizes Google Antigravity for the **Universal LaTeX Protocol (ULP)**. It provides specialized personas and workflow patterns for high-fidelity PDF production.

## Personas
1. **The Typographer**: Focuses on micro-typography, kerning, and document aesthetics.
2. **The TikZ Artist**: Specializes in vector logic diagrams and flowcharts.
3. **The Data Statistician**: Focuses on `pgfplots` and `siunitx` for result reporting.

## Workflow Patterns
### 1. The "Shadow PDF" Pattern
For every `README.md` or `analysis.md` created, Antigravity must immediately generate a corresponding `.tex` file in a `docs/` or `reports/` directory and compile it.

### 2. The standalone TikZ Pattern
Complex diagrams should be developed in `standalone` TeX files first to ensure they compile perfectly before being included in larger reports.

## Mandatory Packages
- `geometry`: For layout.
- `fancyhdr`: For headers.
- `booktabs`: For tables.
- `hyperref`: For interactivity.
- `cleveref`: For intelligent referencing.
- `tikz`: For all graphics.
