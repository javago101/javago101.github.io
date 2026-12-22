# Winter 2027 — Study & Capability Plan (UCLA)

> 本文件位于 `_study/`，Quarto 渲染网站时会自动忽略，不会发布为公开网页。每次新开对话时，Agent 可直接读取本文件了解你的真实课表、教材与重心。
> 如需在本地记录不公开的错题反思或成绩，创建 `_study/private-log.md`（已被 `.gitignore` 忽略，绝不会推送到 GitHub）。

- **Quarter:** Jan 4, 2027 – Mar 12, 2027 | **Finals Week:** Mar 15 – Mar 19, 2027
- **Holidays:** Jan 18 (MLK Day), Feb 15 (Presidents' Day) — 影响 MWF 课程
- **精力分配原则:** 基础学科深潜为主（~55%），科研启蒙（~25%，紧扣 115A + 170S 复用），工程与协作能力（~20%）

---

## 1. 本学期 4 门课程（来自 `WANG-GUOQING-27W.ics`）

### Core #1 · MATH 115A — Linear Algebra
- **教师 / TA:** J. Zuniga Valencia (LEC 2) / U. Jang (DIS 2A)
- **时间地点:** LEC MWF 10:00–10:50 (PAB 1425) | DIS TuTh 10:00–10:50 (Geology 6704)
- **期末诊断:** **Tue, Mar 16, 2027 · 11:30–14:30**
- **主干教材 (Anchor):** *(拿到 Syllabus 后填入，如 Friedberg, Insel, Spence)*
- **按需参考 (≤2):** Axler *Linear Algebra Done Right*（概念直觉）、3Blue1Brown（几何直观）
- **能力目标:** 闭卷完成核心证明并通过反例检验；打通与 CHEM 20A 算符本征态及 ML 低秩近似（SVD/LoRA）的联系；沉淀 2–3 篇精品直觉 Brief 发布到网站。

### Core #2 · MATH 170S — Intro to Probability & Statistics 2: Statistics
- **教师 / TA:** H. Gu (LEC 2) / H. Nguyen (DIS 2A)
- **时间地点:** LEC MWF 11:00–11:50 (Public Affairs 1222) | DIS Tu 11:00–11:50 (MS 5127)
- **期末诊断:** **Thu, Mar 18, 2027 · 18:30–21:30**
- **主干教材 (Anchor):** *(拿到 Syllabus 后填入)*
- **按需参考 (≤2):** Stanford CS229 Statistical Learning Notes（ML 视角对照）
- **能力目标:** 真正吃透 MLE、充分统计量、Fisher 信息、假设检验与回归推断的底层直觉；产出 1–2 个 Python 统计仿真实验（`.ipynb`）。

### Modeling #3 · PHYSICS 1A — Mechanics
- **教师 / TA:** V.V. Vassiliev (LEC 4) / A. Ortiz (DIS 4D)
- **时间地点:** LEC TuTh 14:00–15:50 (Kinsey 1220B) | DIS Wed 14:00–14:50 (PAB 2748)
- **期末诊断:** **Mon, Mar 15, 2027 · 11:30–14:30**
- **主干教材 (Anchor):** *(拿到 Syllabus 后填入)*
- **能力目标:** 走高效建模路线（量纲检查 + 极限情形验证 + 受力抽象），不陷题海；产出 1 个力学仿真 Notebook（复用 `_templates/template_physics.ipynb`）。

### Modeling #4 · CHEM 20A — Chemical Structure
- **教师 / TA:** P. Wilson (LEC 1) / DIS 1C
- **时间地点:** LEC MWF 09:00–09:50 (Young Hall CS50) | DIS Thu 09:00–09:50 (Dodd 175)
- **期末诊断:** **Fri, Mar 19, 2027 · 11:30–14:30**
- **主干教材 (Anchor):** *(拿到 Syllabus 后填入)*
- **能力目标:** 把量子力学算符、波函数正交性与 MATH 115A 内积/特征空间打通；产出 1 个能级/轨道可视化 Notebook（复用 `_templates/template_chemistry.ipynb`）。

---

## 2. 本学期唯一课外科研 & 工程主线（防过载）

紧扣 **MATH 115A（线性代数）+ MATH 170S（数理统计）**，整个 10 周只聚焦 **1 个小而硬的闭环**：
- **论文精读（2–3 篇，每篇 1 页短评）：** 优先选与低秩矩阵/统计推断强相关的经典论文（如 *LoRA: Low-Rank Adaptation of LLMs*、*On Calibration of Modern Neural Networks*），使用 `_templates/template_paper_memo.md`。
- **端到端最小复现（1 个 Mini-Lab）：** 在 Colab 跑通一个带消融实验和数值检查的最小复现，整理成干净代码仓库 + 1 篇可复现 `.ipynb` 发布到网站。

---

## 3. 黄金时间块（免仪式，看一眼即可）

- **周一下午（空闲）：** `115A / 170S` 深度推导 + 召唤 Agent 挑刺证明
- **周五下午（空闲）：** 每 1–2 周选 1 篇最满意的直觉/实验/论文短评，放到 `notes/` 后 `git push` 上线
