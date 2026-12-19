# 个人学术网站详细维护手册

本文档面向 [`javago101.github.io`](https://javago101.github.io/) 的日常更新、扩展配置与故障排查。网站基于 **Quarto + GitHub Actions + GitHub Pages** 构建，内容与样式完全解耦：日常更新头像、简历、论文、项目与课堂笔记均**无需修改 HTML/CSS**，只需编辑对应文件并 `git push` 到 `main` 分支，约 30 秒至 2 分钟即可自动上线。

---

## 目录

1. [仓库目录结构总览](#1-仓库目录结构总览)
2. [个人信息、头像与简历更新](#2-个人信息头像与简历更新)
3. [论文与项目更新（Papers & Projects）](#3-论文与项目更新papers--projects)
4. [课堂笔记更新（Lecture Notes）](#4-课堂笔记更新lecture-notes)
5. [Jupyter Notebook 与 CI 零依赖执行策略](#5-jupyter-notebook-与-ci-零依赖执行策略)
6. [视觉样式、主题与筛选器自定义](#6-视觉样式主题与筛选器自定义)
7. [本地预览与构建验证](#7-本地预览与构建验证)
8. [CI/CD 部署与绑定自定义域名](#8-cicd-部署与绑定自定义域名)
9. [常见问题排查（Troubleshooting）](#9-常见问题排查troubleshooting)

---

## 1. 仓库目录结构总览

```text
javago101.github.io/
├── _quarto.yml                        # 网站全局配置（导航栏、亮/暗主题、KaTeX、freeze 策略）
├── styles.css                         # 自定义学术排版与配色（Inter/JetBrains Mono、UCLA Blue）
├── index.qmd                          # 首页 Bio（jolla 布局、个人简介、研究兴趣、教育背景）
├── papers.qmd                         # Papers & Projects 页面框架（通常无需频繁修改）
├── papers.bib                         # 论文/预印本 BibTeX 数据源（新增论文改这里）
├── projects.yml                       # 项目列表 YAML 数据源（新增项目改这里）
├── assets/
│   ├── profile.jpg                    # 首页圆形头像（直接覆盖即可更新）
│   ├── resume.pdf                     # 简历 PDF（直接覆盖即可更新，全站零断链）
│   └── favicon.svg                    # 浏览器标签页图标
├── notes/
│   ├── index.qmd                      # 课堂笔记总索引（自动扫描、可搜索/按分类筛选表格）
│   ├── _metadata.yml                  # 所有笔记共享默认配置（右侧 TOC、代码复制等）
│   ├── math-115a/                     # 课程子目录示例（.qmd）
│   │   ├── _metadata.yml              # 自动赋予 Math 115A 分类
│   │   └── spectral-theorem.qmd
│   ├── physics-1a/                    # 课程子目录示例（.md）
│   │   ├── _metadata.yml              # 自动赋予 Physics 1A 分类
│   │   └── lagrangian-mechanics.md
│   └── deep-learning/                 # 专题子目录示例（.ipynb）
│       ├── _metadata.yml              # 自动赋予 Deep Learning 分类
│       └── attention-from-scratch.ipynb
├── _templates/                        # 按学科定制的默认笔记模板（Quarto 构建时自动忽略）
│   ├── README.md                      # 模板选用与复制命令速查
│   ├── template_math.tex              # 数学证明型 LaTeX 模板（amsthm）
│   ├── template_math.qmd              # 数学 Quarto 网页笔记模板（KaTeX + Callout）
│   ├── template_physics.ipynb         # 物理推导 + 数值仿真 Notebook 模板
│   ├── template_chemistry.ipynb       # 化学公式 + 常数 + Python 绘图模板
│   ├── template_humanities.tex        # 历史/人文 LaTeX 阅读笔记模板（Chicago 引文）
│   └── template_humanities.md         # 历史/人文 Markdown 网页笔记模板
├── csl/
│   └── academic-date-desc.csl         # 论文引用格式（按年份倒序、附可点击 DOI/URL）
├── filters/
│   └── highlight-author.lua           # Pandoc Lua 过滤器（自动加粗 "Aiden Wang"）
├── .github/workflows/
│   └── publish.yml                    # GitHub Actions 自动渲染并推送至 gh-pages
├── README.md                          # 精简速查说明
└── MAINTENANCE.md                     # 本文档（详细维护手册）
```

> **提示：** `_site/` 与 `.quarto/` 已在 `.gitignore` 中忽略，请勿手动提交生成产物。若将来在 `.qmd` 中使用可执行代码块，请**保留并提交** `_freeze/` 目录。

---

## 2. 个人信息、头像与简历更新

### 2.1 更换头像
- 准备一张正方形裁剪（推荐 `600×600` 或 `800×800`，大小建议 `< 500 KB`）的个人照片，直接覆盖 `assets/profile.jpg`。
- 页面会自动渲染为圆形头像（`image-shape: round`），无需手动裁剪圆角。

### 2.2 更新简历 PDF
- 将最新简历重命名为 `resume.pdf`，直接覆盖 `assets/resume.pdf`。
- 顶部导航栏 **Resume** 与首页 **Resume** 按钮均指向 `assets/resume.pdf`（并在 `_quarto.yml` 的 `project.resources` 中显式声明），覆盖后自动生效，不会产生断链。

### 2.3 修改个人简介、研究兴趣与教育背景
直接编辑 `index.qmd`：
- 修改 `subtitle`（姓名下方的副标题）或 `about.links`（可按需新增 Google Scholar、LinkedIn、X/Twitter 等按钮）。
- 修改 `::: {.bio-lead}` 区块内的英文/中文个人简介。
- 在 `::: {.interest-list}` 中增删 Markdown 无序列表项即可自动渲染为横向圆角标签（无需写 HTML）：
  ```markdown
  ::: {.interest-list}
  - Machine Learning Theory
  - Optimization & Generalization
  - Deep Learning Architectures
  :::
  ```

### 2.4 替换联系邮箱或新增社交图标
邮箱出现在以下两个文件中，替换真实邮箱时请同步更新：
1. `_quarto.yml` -> `website.navbar.right` 中的 `mailto:aiden@ucla.edu`
2. `index.qmd` -> `about.links` 中的 `mailto:aiden@ucla.edu`

若需在顶部导航栏右侧新增社交链接（例如 Google Scholar 或 LinkedIn），可在 `_quarto.yml` 的 `website.navbar.right` 中追加：
```yaml
      - icon: linkedin
        href: https://www.linkedin.com/in/<your-id>
        aria-label: LinkedIn
        target: _blank
```
> 图标名称支持全部 [Bootstrap Icons](https://icons.getbootstrap.com/)。

---

## 3. 论文与项目更新（Papers & Projects）

`papers.qmd` 分为两大自动渲染区块：**Publications & Preprints**（由 `papers.bib` 驱动）与 **Selected Projects**（由 `projects.yml` 驱动）。

### 3.1 新增或修改论文（`papers.bib`）
直接打开 `papers.bib`，追加标准 BibTeX 条目即可。网站渲染时会自动：
- 通过 `nocite: "@*"` 列出所有条目；
- 使用 `csl/academic-date-desc.csl` 按发表年份**倒序排列**；
- 通过 `filters/highlight-author.lua` 自动加粗 **Aiden Wang**；
- 在页面顶部提供实时搜索框（支持按标题、作者、会议/期刊、年份筛选）。

常用 BibTeX 模板：

```bibtex
% 1. 预印本 / arXiv
@misc{wang2026example_preprint,
  title   = {Your Preprint Title Here},
  author  = {Aiden Wang and Coauthor Name},
  year    = {2026},
  note    = {arXiv preprint arXiv:2601.00000},
  url     = {https://arxiv.org/abs/2601.00000}
}

% 2. 会议论文（NeurIPS / ICML / ICLR 等）
@inproceedings{wang2026example_conf,
  title     = {Your Conference Paper Title},
  author    = {First Author and Aiden Wang and Third Author},
  booktitle = {Advances in Neural Information Processing Systems (NeurIPS)},
  year      = {2026},
  pages     = {100--112},
  url       = {https://openreview.net/forum?id=xxxxxx}
}

% 3. 期刊论文
@article{wang2026example_journal,
  title   = {Your Journal Article Title},
  author  = {Aiden Wang and Advisor Name},
  journal = {Journal of Machine Learning Research},
  volume  = {27},
  number  = {4},
  pages   = {1--28},
  year    = {2026},
  doi     = {10.0000/example.doi}
}
```

> **大小写保护小技巧：** BibTeX/CSL 默认会将标题中的部分词转为句首大写。若标题包含专有名词或缩写（如 `{UCLA}`、`{Transformer}`、`{SGD}`、`{PyTorch}`），用英文花括号 `{}` 包裹即可保持原样大小写。

### 3.2 新增或修改项目（`projects.yml`）
打开 `projects.yml`，按以下 YAML 格式追加条目即可：

```yaml
- title: "项目名称"
  date: "2026-06-15"
  description: "一两句话概括项目目标、方法与关键结果（会被搜索筛选框检索）。"
  categories: [PyTorch, Optimization, Applied Math]
  path: https://github.com/javago101/<repo-name>
```

字段说明：
- `title`：项目标题（点击后跳转到 `path`）。
- `date`：用于倒序排序（格式 `YYYY-MM-DD`），页面显示为 `MMM YYYY`。
- `description`：项目简介（可被筛选框检索）。
- `categories`：技术栈/主题标签（可被筛选框检索）。
- `path`：项目链接（GitHub 仓库、Demo 或文档 URL）。

---

## 4. 课堂笔记更新（Lecture Notes）

`notes/index.qmd` 会自动递归扫描 `notes/` 下所有 `.qmd`、`.md` 和 `.ipynb` 文件，生成带**日期倒序、关键词筛选（覆盖日期/标题/课程主题/摘要）与右侧分类过滤**的笔记表格。

### 4.1 在已有课程目录添加笔记
推荐使用仓库内置的 [`_templates/`](_templates/README.md) 学科默认模板，直接复制到目标课程目录（如 `notes/math-115a/`、`notes/physics-1a/`、`notes/deep-learning/`）即可开写，文件命名建议采用小写连字符风格：

```bash
# 数学（网页发布用 .qmd；纯 PDF 证明可用 template_math.tex）
cp _templates/template_math.qmd notes/math-115a/lecture-08-diagonalization.qmd

# 物理 / 化学（直接用 .ipynb，本地运行保存输出后提交）
cp _templates/template_physics.ipynb notes/physics-1a/lecture-05-work-energy.ipynb
cp _templates/template_chemistry.ipynb notes/chem-20a/lecture-01-bohr-model.ipynb

# 历史与人文（网页发布用 .md；学术论文/脚注引文可用 template_humanities.tex）
cp _templates/template_humanities.md notes/history/week-03-reading.md
```

#### 模板 A：Quarto 文档（`.qmd`）
适合包含 LaTeX 公式、定理/证明折叠框（Callout）与静态代码示例的笔记：

```markdown
---
title: "Singular Value Decomposition (SVD)"
date: "2026-04-10"
description: "Existence, geometric interpretation, and Eckart–Young low-rank approximation."
categories:
  - Math 115A
  - Linear Algebra
---

## Statement

For any $A \in \mathbb{R}^{m \times n}$, there exist orthogonal matrices $U \in O(m)$, $V \in O(n)$ and $\Sigma \in \mathbb{R}^{m \times n}$ such that

$$A = U \Sigma V^\top.$$

::: {.callout-note title="Theorem (Eckart–Young–Mirsky)"}
The truncated SVD $A_k = \sum_{i=1}^k \sigma_i u_i v_i^\top$ is the best rank-$k$ approximation to $A$ in both spectral and Frobenius norms.
:::

::: {.callout-tip title="Proof" collapse="true"}
写证明过程，默认折叠，点击展开。
:::
```

#### 模板 B：纯 Markdown（`.md`）
适合直接从 Obsidian / Typora / VS Code 导出的笔记。**省略 `categories` 时会自动继承当前文件夹 `_metadata.yml` 中的课程标签**：

```markdown
---
title: "Hamiltonian Mechanics"
date: "2026-04-12"
description: "Legendre transform, canonical equations, and phase space flow."
---

## Legendre Transform

$$\mathcal{H}(q, p, t) = \sum_{i=1}^n p_i \dot{q}_i - \mathcal{L}(q, \dot{q}, t)$$
```

#### 模板 C：Jupyter Notebook（`.ipynb`）
1. 在 JupyterLab / VS Code 中新建或打开 `.ipynb`。
2. 在**最顶部**插入一个 **Raw Cell**（注意：Cell 类型必须是 `Raw`，不是 `Markdown` 或 `Code`），填入 YAML 元数据：
   ```yaml
   ---
   title: "Diffusion Models: DDPM Objective Derivation"
   date: "2026-05-01"
   description: "Variational lower bound (ELBO), simplified noise-prediction loss, and sampling loop."
   categories:
     - Deep Learning
     - Generative Models
   ---
   ```
3. 在本地运行完所有代码单元格，确保文本输出与 matplotlib/seaborn 图像已保存进 `.ipynb` 文件。
4. 保存文件并 `git push`。

### 4.2 新建一门新课程或专题目录
例如新增 `Math 131A`（实分析）：
1. 创建文件夹 `notes/math-131a/`。
2. 在该目录内新建 `notes/math-131a/_metadata.yml`：
   ```yaml
   categories:
     - Math 131A
   ```
3. 以后往 `notes/math-131a/` 放入的任何 `.qmd`/`.md`/`.ipynb` 都会自动出现在 `Lecture Notes` 总表中，并自动继承 `Math 131A` 分类和右侧目录（TOC）。

> **重要细节（Quarto 分类覆盖规则）：**  
> 如果笔记自身 Frontmatter **不写** `categories`，会自动继承目录 `_metadata.yml` 的分类（例如 `Math 131A`）。  
> 如果笔记自身 Frontmatter **写了** `categories`（想补充细分子主题，如 `Metric Spaces`），Quarto 会**替换**而非追加目录级 `categories`——因此请在笔记 Frontmatter 中把课程名一起写上，例如 `categories: [Math 131A, Metric Spaces]`。

---

## 5. Jupyter Notebook 与 CI 零依赖执行策略

`_quarto.yml` 中已配置：
```yaml
execute:
  freeze: auto
```

这套策略的核心原则是：**让 GitHub Actions 永远不需要安装 Python / PyTorch / NumPy，保持 30 秒级高速构建**。请按文件类型遵循以下规则：

| 文件与写法 | 本地是否需要运行？ | CI 行为 |
| :--- | :--- | :--- |
| `.ipynb`（Jupyter Notebook） | 在本地运行并保存结果后提交 | Quarto 默认**不重新执行** `.ipynb`，直接渲染已保存的代码、终端输出与内嵌图片 |
| `.md` 或 `.qmd` 中的静态代码块（```` ```python ````） | 无需运行 | 仅语法高亮显示，不调用 Python |
| `.qmd` 中的可执行代码块（```` ```{python} ````） | **需要**在本地先执行一次 `quarto render`，并将生成的 `_freeze/` 目录一起 `git add` 提交 | CI 直接读取 `_freeze/` 缓存结果，不运行 Python |

> **建议：** 日常做实验/画图优先使用 `.ipynb`（本地跑完直接 push）；写纯公式推导与示例代码优先使用 `.qmd`/`.md` 搭配静态代码块 ```` ```python ````（不带花括号 `{}`）。

### 5.1 在 Google Colab / Kaggle 云端一键调用模板

你可以直接在云端打开 `_templates/` 中的 Notebook 模板，无需本地配置 Python 环境：

| 学科模板 | Google Colab 一键直开 | Kaggle / Raw 直链 |
| :--- | :--- | :--- |
| **Physics** | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/javago101/javago101.github.io/blob/main/_templates/template_physics.ipynb) | [template_physics.ipynb (Raw)](https://raw.githubusercontent.com/javago101/javago101.github.io/main/_templates/template_physics.ipynb) |
| **Chemistry** | [![Open In Colab](https://colab.research.google.com/assets/colab-badge.svg)](https://colab.research.google.com/github/javago101/javago101.github.io/blob/main/_templates/template_chemistry.ipynb) | [template_chemistry.ipynb (Raw)](https://raw.githubusercontent.com/javago101/javago101.github.io/main/_templates/template_chemistry.ipynb) |

**Google Colab 一键写完直接发布：**
1. 点击上方 **Open In Colab** 按钮打开模板，修改第一格 YAML 元数据（`title`、`date`、`description`、`categories`）。
2. 执行 **Runtime → Run all**，确保代码输出与图表全部渲染并保存在 Notebook 中。
3. 点击 **File → Save a copy in GitHub**，仓库选择 `javago101/javago101.github.io`、分支选 `main`、路径改为 `notes/<course>/<note-name>.ipynb` 提交，GitHub Actions 约 30 秒自动发布上线。
   > *兼容性说明：* 即使 Colab 将首格 YAML 保存为 Text（Markdown）单元格，Quarto 同样能正确解析为页面元数据，不会泄露到正文中。

**Kaggle Notebooks 调用方式：**
1. 新建 Notebook → **File → Import Notebook**，选择 GitHub 导入 `javago101/javago101.github.io` 中的模板，或通过 **Link / URL** 粘贴上方 Raw 直链。
2. 推荐首次导入后保存为私密母版（如 `Template - Physics`），后续每次上课直接点 **Copy & Edit** 复用。
3. 全部运行保存输出（**Save Version → Save & Run All**）后，下载 `.ipynb`（或通过 GitHub 关联导出）放到 `notes/<course>/` 推送至 `main` 即可。

---

## 6. 视觉样式、主题与筛选器自定义

### 6.1 调整配色与字体（`styles.css`）
亮/暗模式核心色彩集中定义在 `styles.css` 顶部 CSS 变量中，修改此处即可全局生效：
- 亮色模式（`:root`）：`--academic-accent: #2774AE`（UCLA Blue）
- 暗色模式（`body.quarto-dark`）：`--academic-accent: #6CB4EE`
- 字体：正文 `Inter`，代码 `JetBrains Mono`（在 `_quarto.yml` 的 `include-in-header` 引入 Google Fonts，并带系统字体回退）。

### 6.2 调整筛选字段
- **Lecture Notes**（`notes/index.qmd`）：已显式配置 `filter-ui: [date, title, categories, description]`，确保筛选框同时检索日期、标题、课程/主题标签和摘要。若日后新增自定义列（如 `author`），将其加入该数组即可。
- **Papers & Projects**（`papers.qmd`）：
  - Projects 使用 Quarto 原生 `filter-ui: [date, title, categories, description]`；
  - Publications 使用 `#papers-filter` 轻量脚本对 `#refs .csl-entry` 进行全文子串筛选。

### 6.3 修改论文自动加粗的作者姓名变体
若将来发表论文时使用不同署名格式（例如中间名缩写），可编辑 `filters/highlight-author.lua` 中的 `is_target_name` 函数，追加匹配条件即可。

### 6.4 更换网站 Favicon
替换 `assets/favicon.svg` 即可更新浏览器标签页图标。

---

## 7. 本地预览与构建验证

日常小改动（改文字、加 BibTeX、放已跑完的 `.ipynb`）可直接 `git push` 由 CI 自动构建；若进行较大样式改动或测试新 `.qmd` 排版，推荐在本地安装 Quarto 实时预览。

### 7.1 安装 Quarto
- **macOS（Homebrew）：** `brew install --cask quarto`
- **Windows（Winget）：** `winget install Posit.Quarto`
- **Linux / 官方安装包：** 前往 [quarto.org/docs/get-started](https://quarto.org/docs/get-started/) 下载。

### 7.2 常用本地命令
```bash
# 1. 启动本地热重载预览服务器（保存文件自动刷新浏览器）
quarto preview

# 2. 全量构建静态站点到 _site/（用于推送前完整检查错误）
quarto render
```

### 7.3 标准提交推送流程
```bash
git status
git add .
git commit -m "Add Math 115A SVD lecture note"
git push origin main
```

---

## 8. CI/CD 部署与绑定自定义域名

### 8.1 自动发布流程（`.github/workflows/publish.yml`）
每次推送到 `main` 分支后，GitHub Actions 会自动执行：
1. 检出 `main` 分支代码；
2. 安装最新版 Quarto CLI；
3. 运行 `quarto render` 生成 `_site/`；
4. 将 `_site/` 强制部署到 `gh-pages` 分支（并禁用 Jekyll，保护 `site_libs/` 静态资源）；
5. GitHub Pages 检测到 `gh-pages` 更新后自动发布到 `https://javago101.github.io/`。

你可以在 GitHub 仓库的 **Actions** 标签页查看每次构建日志；如需在不修改代码的情况下手动重跑部署，进入 **Actions → Publish Website to GitHub Pages → Run workflow** 即可。

### 8.2 后续绑定自定义域名（例如 `aidenwang.me`）
无需重构仓库，按以下四步即可无缝切换：
1. 在仓库根目录创建纯文本文件 `CNAME`，仅写入你的域名（如 `aidenwang.me`，不要带 `https://`）。
2. 在 `_quarto.yml` 的 `project.resources` 列表中添加 `- CNAME`，并将 `website.site-url` 改为 `https://aidenwang.me`。
3. 提交并推送至 `main`，确认 `gh-pages` 分支根目录已包含 `CNAME`。
4. 在域名服务商配置 DNS（Apex 域名配置 GitHub Pages 的 4 条 `A` 记录，或 `www` 子域名配置 `CNAME` 指向 `javago101.github.io`），然后在 GitHub 仓库 **Settings → Pages** 勾选 **Enforce HTTPS**。

---

## 9. 常见问题排查（Troubleshooting）

### Q1：新放进 `notes/` 的笔记没有出现在 Lecture Notes 列表里？
- 检查文件扩展名是否为 `.qmd`、`.md` 或 `.ipynb`。
- 检查文件顶部 YAML Frontmatter 的 `---` 是否成对闭合、冒号后是否有空格、含冒号的标题是否加了英文双引号（例如 `title: "Part 1: Basics"`）。
- 如果是 `.ipynb`，确认元数据写在顶部的 **Raw Cell** 中，而不是 Markdown Cell。

### Q2：新笔记的分类（Course / Topics）丢了课程名？
- 参见 [4.2 节的分类覆盖规则](#42-新建一门新课程或专题目录)：当文件自身写了 `categories:` 时，会覆盖文件夹 `_metadata.yml` 的默认值，把课程名写进文件的 `categories` 列表即可。

### Q3：GitHub Actions 构建失败，提示找不到 `python3` / `jupyter` / 某第三方库？
- 通常是某个 `.qmd` 文件中写了可执行代码块 ```` ```{python} ````，但没有在本地运行 `quarto render` 并提交 `_freeze/` 目录。
- 解决方法：
  - 若只需展示代码（不需实时运行），去掉花括号改为静态代码块 ```` ```python ````；
  - 若确实需要执行并展示结果，请在本地跑一次 `quarto render`，将生成的 `_freeze/` 目录 `git add _freeze && git commit && git push`。

### Q4：`papers.bib` 新增论文后构建报错或未显示？
- 检查 BibTeX 语法：每条字段末尾是否有英文逗号（最后一行可省略），花括号 `{}` 是否成对闭合，citation key（如 `wang2026xxx`）是否与已有条目重复。

### Q5：推完代码后，网页上的头像或简历看起来还是旧版本？
- 先到 GitHub **Actions** 确认 `Publish Website to GitHub Pages` 与 `pages-build-deployment` 两个任务均已变绿。
- GitHub Pages CDN 和浏览器会缓存图片与 PDF，按 `Ctrl+Shift+R`（macOS 为 `Cmd+Shift+R`）强制刷新或使用无痕窗口查看即可。
