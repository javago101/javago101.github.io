# Course Note Templates (`_templates/`)

This folder holds reusable starter templates tailored to different academic disciplines. Quarto ignores `_templates/` during website builds, so you can safely keep drafts and templates here without publishing them.

## Template Guide

| Discipline | Primary Template | Quarto Web Counterpart | Recommended Use |
| :--- | :--- | :--- | :--- |
| **Mathematics** | [`template_math.tex`](template_math.tex) | [`template_math.qmd`](template_math.qmd) | Use `.tex` for proof-heavy PDF notes/problem sets (`amsthm`), or copy `.qmd` into `notes/<course>/` to publish directly on the site. |
| **Physics** | [`template_physics.ipynb`](template_physics.ipynb) | *(renders natively)* | Combines LaTeX derivations, dimensional checks, and Python/Matplotlib simulations. Copy into `notes/<course>/`, run locally, and push. |
| **Chemistry** | [`template_chemistry.ipynb`](template_chemistry.ipynb) | *(renders natively)* | Combines thermodynamic/quantum models, constants callouts, and Python calculations/plots. Copy into `notes/<course>/`, run locally, and push. |
| **History / Humanities** | [`template_humanities.tex`](template_humanities.tex) | [`template_humanities.md`](template_humanities.md) | Use `.tex` for Chicago-notes reading briefs/essays (`biblatex`), or copy `.md` into `notes/<course>/` for fast web notes. |

## Quick Usage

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
