# Course Note Templates (`_templates/`)

This folder holds reusable starter templates tailored to different academic disciplines. Quarto ignores `_templates/` during website builds, so you can safely keep drafts and templates here without publishing them.

## Template Guide & Cloud Launchers

| Discipline | Primary Template | Quarto Web Counterpart | Cloud Launch (Colab / Kaggle Raw) |
| :--- | :--- | :--- | :--- |
| **Mathematics** | [`template_math.tex`](template_math.tex) | [`template_math.qmd`](template_math.qmd) | Import `.tex` into Overleaf via GitHub, or copy `.qmd` to `notes/<course>/` |
| **Physics** | [`template_physics.ipynb`](template_physics.ipynb) | *(renders natively)* | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/javago101/javago101.github.io/blob/main/_templates/template_physics.ipynb) · [Raw URL (Kaggle)](https://raw.githubusercontent.com/javago101/javago101.github.io/main/_templates/template_physics.ipynb) |
| **Chemistry** | [`template_chemistry.ipynb`](template_chemistry.ipynb) | *(renders natively)* | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/javago101/javago101.github.io/blob/main/_templates/template_chemistry.ipynb) · [Raw URL (Kaggle)](https://raw.githubusercontent.com/javago101/javago101.github.io/main/_templates/template_chemistry.ipynb) |
| **History / Humanities** | [`template_humanities.tex`](template_humanities.tex) | [`template_humanities.md`](template_humanities.md) | Import `.tex` into Overleaf via GitHub, or copy `.md` to `notes/<course>/` |
| **ML Paper Memo** | [`template_paper_memo.md`](template_paper_memo.md) | *(renders natively)* | 1-page critical research memo (insight, hidden assumptions, minimal ablation) — copy into `notes/deep-learning/` |

## Cloud Workflow (Google Colab & Kaggle)

### Google Colab (One-Click Open → Direct Push to GitHub)
1. Click an **Open In Colab** badge above to launch the template directly in Colab.
2. Edit the top YAML cell (`title`, `date`, `description`, `categories`) and run all code cells (**Runtime → Run all**) so plots and outputs are saved inside the notebook.
3. Click **File → Save a copy in GitHub**:
   - **Repository:** `javago101/javago101.github.io`
   - **Branch:** `main`
   - **File path:** `notes/<course>/<note-name>.ipynb` (e.g., `notes/physics-1a/lecture-05.ipynb`)
4. GitHub Actions automatically rebuilds and publishes the note within ~30 seconds. *(Quarto parses top YAML metadata cleanly whether Colab saves Cell 1 as a Raw or Text/Markdown cell.)*

### Kaggle Notebooks
1. Create a new Notebook → **File → Import Notebook** → import from GitHub (`javago101/javago101.github.io`) or paste the **Raw URL** above.
2. *(Optional tip)* Save each imported template once as a private master notebook on Kaggle (`Template - Physics` / `Template - Chemistry`) and click **Copy & Edit** whenever you start a new lecture.
3. After running all cells (**Save Version → Save & Run All**), download the `.ipynb` (or export via GitHub link) into `notes/<course>/` and push to `main`.

## Local Quick Usage

```bash
# Example: start a new Physics lecture note
cp _templates/template_physics.ipynb notes/physics-1a/lecture-05-work-energy.ipynb

# Example: start a new Math web note
cp _templates/template_math.qmd notes/math-115a/lecture-08-diagonalization.qmd

# Example: start a new Chemistry course folder & note
mkdir -p notes/chem-20a
printf "categories:\n  - Chem 20A\n" > notes/chem-20a/_metadata.yml
cp _templates/template_chemistry.ipynb notes/chem-20a/lecture-01-bohr-model.ipynb
```

Remember to update `title`, `date`, `description`, and `categories` at the top of the copied file before committing.
