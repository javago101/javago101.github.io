---
title: "Euler–Lagrange Equations & Conservation Laws"
date: "2026-01-29"
description: "Principle of stationary action, generalized coordinates, and Noether's symmetry-conservation correspondence."
---

> This sample note is a plain `.md` file that omits `categories` in its frontmatter — it automatically inherits **Physics 1A** from `notes/physics-1a/_metadata.yml`.

## Principle of Stationary Action

Consider a mechanical system described by generalized coordinates $q(t) = (q_1(t), \dots, q_n(t))$ with kinetic energy $T(q, \dot{q})$ and potential energy $V(q)$. The **Lagrangian** is defined as

$$\mathcal{L}(q, \dot{q}, t) = T(q, \dot{q}) - V(q),$$

and the **action functional** over $[t_1, t_2]$ is

$$S[q] = \int_{t_1}^{t_2} \mathcal{L}\big(q(t), \dot{q}(t), t\big)\,dt.$$

Requiring the first variation $\delta S = 0$ for all smooth perturbations $\eta(t)$ vanishing at the endpoints ($\eta(t_1) = \eta(t_2) = 0$) yields the **Euler–Lagrange equations**:

$$\frac{d}{dt}\left(\frac{\partial \mathcal{L}}{\partial \dot{q}_i}\right) - \frac{\partial \mathcal{L}}{\partial q_i} = 0, \qquad i = 1, \dots, n.$$

## Worked Example: Simple Pendulum

For a bob of mass $m$ on a massless rigid rod of length $\ell$ parametrized by angle $\theta(t)$:

$$T = \frac{1}{2} m \ell^2 \dot{\theta}^2, \qquad V = -m g \ell \cos\theta.$$

Computing derivatives of $\mathcal{L} = \frac{1}{2} m \ell^2 \dot{\theta}^2 + m g \ell \cos\theta$:

$$\frac{\partial \mathcal{L}}{\partial \dot{\theta}} = m \ell^2 \dot{\theta}, \qquad \frac{\partial \mathcal{L}}{\partial \theta} = -m g \ell \sin\theta.$$

Substituting into the Euler–Lagrange equation immediately recovers the nonlinear pendulum equation:

$$\ddot{\theta} + \frac{g}{\ell}\sin\theta = 0.$$

## Cyclic Coordinates & Conservation

If a coordinate $q_k$ does not appear explicitly in $\mathcal{L}$ ($\frac{\partial \mathcal{L}}{\partial q_k} = 0$), it is called **cyclic** (ignorable), and its conjugate generalized momentum

$$p_k = \frac{\partial \mathcal{L}}{\partial \dot{q}_k}$$

is conserved in time ($\dot{p}_k = 0$). More generally, **Noether's Theorem** pairs every continuous differentiable symmetry of the action with a conserved quantity:

| Symmetry | Conserved Quantity |
| :--- | :--- |
| Time translation ($t \mapsto t + \varepsilon$) | Total energy $E$ |
| Spatial translation ($\mathbf{r} \mapsto \mathbf{r} + \boldsymbol{\varepsilon}$) | Linear momentum $\mathbf{p}$ |
| Spatial rotation | Angular momentum $\mathbf{L}$ |
