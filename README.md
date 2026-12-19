# Aiden Wang — Personal Academic Website

Minimalist personal academic website built with [Quarto](https://quarto.org) and automatically published to **GitHub Pages** (`https://javago101.github.io`) via GitHub Actions.

> **详细中文维护手册：** 完整目录说明、各类模板、Jupyter 零依赖构建策略、自定义域名与故障排查请查看 [**`MAINTENANCE.md`**](MAINTENANCE.md)。

## Quick Maintenance Guide (Zero HTML/CSS Required)

Every push to `main` automatically rebuilds and publishes the site to the `gh-pages` branch within 1–2 minutes.

### 1. Update Profile Photo or Resume
- **Profile Photo:** Replace [`assets/profile.jpg`](assets/profile.jpg) with your headshot (square crop recommended).
- **Resume / CV:** Replace [`assets/resume.pdf`](assets/resume.pdf) with your latest PDF — the top navbar and Bio button update automatically with zero broken links.
- **Bio & Contact Email:** Edit [`index.qmd`](index.qmd) and replace `aiden@ucla.edu` in [`_quarto.yml`](_quarto.yml) and [`index.qmd`](index.qmd).

### 2. Add a Lecture Note (`.ipynb`, `.md`, or `.qmd`)
Drop a new file into any course subfolder under `notes/` (e.g., `notes/math-115a/`, `notes/physics-1a/`, `notes/deep-learning/`, or create a new folder with its own `_metadata.yml`):

- **Jupyter Notebook (`.ipynb`):** Run the notebook locally so outputs/plots are saved inside the `.ipynb`, add a **raw** top cell with YAML metadata (`title`, `date`, `description`), and push. Because `_quarto.yml` sets `execute: freeze: auto`, GitHub Actions renders saved outputs directly without installing Python/ML packages.
- **Markdown (`.md`) or Quarto (`.qmd`):** Add YAML frontmatter (`title`, `date`, `description`) at the top and push. Course categories and right-hand TOC are inherited automatically from the folder's `_metadata.yml`.
- **Executable `{python}` blocks in `.qmd`:** If you ever use live `{python}` chunks inside a `.qmd`, run `quarto render` locally once and commit the generated `_freeze/` folder so CI uses the cached outputs.

### 3. Add a Paper or Project
- **Papers / Preprints:** Append a BibTeX entry to [`papers.bib`](papers.bib). Entries are automatically formatted, sorted newest-first, and bold **Aiden Wang**.
- **Projects:** Append a YAML entry to [`projects.yml`](projects.yml).

### 4. Local Preview (Optional)
```bash
quarto preview
```

### 5. Custom Domain (Optional)
To connect a custom domain later, add a `CNAME` file containing your domain name in the repository root, list `CNAME` under `project.resources` in `_quarto.yml`, and configure your DNS + GitHub Pages custom domain setting.
