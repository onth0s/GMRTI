## SECTION 4 — Temporal Anchoring

### 4a — The Drift Problem `[STABLE]`

`[PLAIN]` The "you" who writes a note today and the "you" who reads it in five
years are not the same person. As you learn and change, your inner dictionary
drifts, which means you can easily misread your own past notes.

**4a.1** Every semantic covenant is in constant motion. Experience, reflection,
    encounter with new ideas, and the passage of time all alter the
    edge-structure of a covenant continuously.

**4a.2** This creates a problem for all three transmission modes, but most
    acutely for Self-to-Future-Self transmission: the entity that encoded a
    message at *t₁* is not semantically identical to the entity that will decode
    it at *t₂*.

**4a.3** Without temporal anchoring, documentation — the primary technology for
    self-to-future-self transmission — is vulnerable to silent distortion: the
    author re-reads their own work through a covenant that has drifted, reading
    meaning into or out of the text that the original encoding did not contain.
    This distortion is typically invisible to the author, which makes it more
    dangerous than external transmission failure.

### 4b — Temporal Anchoring Operations `[PROVISIONAL]`
`[PLAIN]` To stop your guides and notes from drifting away, update them with
small, careful nudges over time rather than throwing everything out and starting
over every time something changes.

**4b.1** The GMRTI prescribes the following temporal anchoring practices:

- **4b.1i** *Date-stamping of covenant states*: major documents and framework
    articulations should be explicitly dated and treated as expressions of the
    author's covenant at that moment, not as timeless declarations. The
    timestamp on each compiled revision of this document is an instance of this
    practice.
- **4b.1ii** *Drift logging*: where a thinker is aware that their understanding
    of a key concept has changed, that change should be explicitly documented,
    linking the old edge-structure to the new one and identifying the experience
    or argument that drove the transition.
- **4b.1iii** *Reconstruction protocols*: when re-engaging with past work, the
    reader — even if identical to the author — should perform a Generative
    Reconstruction, attempting to recover the *t₁* edge-structure rather than
    reading the document through the current *t₂* covenant.

**4b.2** Temporal anchoring cannot be applied exhaustively without prohibitive
    cost. It is therefore a prioritization problem: anchor the edge-clusters
    most likely to drift significantly and most critical to the transmission's
    long-term integrity. Axiomatic-layer clusters warrant anchoring before
    Surface clusters, precisely because their drift is least visible and most
    consequential. `[PROVISIONAL]`

**4b.3 — Dynamic Re-Anchoring and Exponential Smoothing Heuristic**
`[PROVISIONAL]`

To stabilize Artifact Anchors against continuous Temporal Drift, GMRTI defines
**Dynamic Re-Anchoring**: treating the anchor not as an immutable coordinate,
but as a damped moving average updated via successive declaration states
$A_{decl,t}$.
- **The Smoothing Gain Axiom**: To prevent anchor oscillation and maintain
  stability under noisy or local fluctuations, updates are scaled by a smoothing
  gain $\lambda \in (0, 1]$ (with inertia/damping weight $1 - \lambda$,
  $\lambda = 0.15$ as an operational default, and $\lambda = 1.0$ as the
  degenerate no-anchor limit):
  $$A_{t+1} = (1 - \lambda)A_t + \lambda A_{decl,t} = A_t + \lambda (A_{decl,t} - A_t)$$
- **Lag-Bounded Tracking Principle**: Formulating the linear update over a
  normed/vector (or geodesic) embedding of declaration states equipped with a
  normalized operational distance metric $d(A_{decl,t+1}, A_{decl,t}) \in [0,
  1]$ (measured as normalized probe-response or weighted hypergraph edit
  distance; the formal tracking bound holds in the normed embedding, whereas
  arbitrary metric spaces lack linear convex combinations), under an incoming
  sequence of gradual declarations with bounded drift rate
  $\delta = \sup_t d(A_{decl,t+1}, A_{decl,t})$, the steady-state tracking lag
  of the smoothed anchor, measured post-update relative to the current reference
  declaration, is bounded by:
  $$\limsup_{t \to \infty} d(A_{t+1}, A_{decl,t}) \le \delta \frac{1 - \lambda}{\lambda}$$
Because $d \in [0, 1]$, this bound is non-trivial only within the gradual drift
regime $\delta \le \frac{\lambda}{1 - \lambda}$ (e.g., $\delta \le 0.176$ at the
default $\lambda = 0.15$).
- **Discontinuous Paradigm-Shift Reset Gate**: Exponential smoothing assumes
  gradual drift ($\delta$ small). When a ratified Axiomatic replacement (§2b,
  §3f) produces a discontinuous per-step innovation exceeding a coupled
  threshold $d(A_{decl,t}, A_{decl,t-1}) > \Delta_{\text{step}}$ — coupled
  directly to the non-triviality ceiling $\Delta_{\text{step}} :=
  \frac{\lambda}{1 - \lambda}$ (default $\Delta_{\text{step}} \approx 0.176$ at
  $\lambda = 0.15$, eliminating any unguaranteed dead zone) — or when an
  explicit Axiomatic replacement is ratified, EMA
  smoothing at $\lambda = 0.15$ would trap the Artifact Anchor in an incoherent
  hybrid state for $\sim 15+$ epochs ($0.85^{15} \approx 0.087$). Crossing
  $\Delta_{\text{step}}$ therefore bypasses smoothing and triggers an explicit
  **discrete anchor reset** ($A_{t+1} := A_{decl,t}$) logged as a paradigm
  transition, while steady gradual drift ($\delta \le \Delta_{\text{step}}$)
  remains strictly within the non-trivial tracking bound. The update is a
  continuous-space heuristic modeling
  revision inertia (on discrete textual or hypergraph anchors, it is
  operationalized by admitting a bounded fraction of proposed deltas per
  maintenance epoch; `[PROVISIONAL]` for discrete anchors, as $A_t$ as a
  discrete hypergraph is not directly averaged and no formal equivalence to the
  normed-space lag bound is proven). Any transient initial
  offset in the normed embedding decays geometrically as $(1 - \lambda)^t$. At
  $\lambda = 1.0$ the lag is $0$ (no anchor, full tracking), consistent with
  §4b.3i. This frames the choice of $\lambda$ as a formal tradeoff: smaller
  $\lambda$ suppresses local variance and prevents oscillation, while larger
  $\lambda$ minimizes steady-state tracking lag behind authentic covenant
  evolution.

```diagram LR
TITLE: Dynamic Re-Anchoring Exponential Smoothing Loop
DECL["New Declaration A_decl,t — Proposed covenant update"]
DAMP("Damping Update — A_t+1 = (1 - lambda)A_t + lambda A_decl,t")
ANCHOR["Smoothed Anchor A_t+1 — Lag bounded by delta(1 - lambda)/lambda"]
DECL -->|weighted by lambda| DAMP
DAMP --> ANCHOR
ANCHOR -->|inertia (1 - lambda)| DAMP
```

```mirror qa
TITLE: Dynamic Re-Anchoring Tradeoff
TARGET: [[4b — Temporal Anchoring Operations]]
Q: Why use a smoothing gain lambda in (0, 1] instead of locking Artifact Anchors immutably or updating them immediately?
A: An immutable anchor snaps under authentic covenant evolution, while immediate full tracking (lambda = 1.0) chases transient noise. Exponential smoothing with default lambda = 0.15 suppresses local chop while bounding steady-state tracking lag to delta * (1 - lambda) / lambda (§4b.3).
```

- **4b.3i — The Floating Sea-Anchor Allegory**
    `[ALLEGORY: DYNAMIC-REANCHORING]`
    `Route: iron anchor (rigid) vs. no anchor (lambda=1) vs. sea-anchor (damped
    lambda in (0,1]) -> stability with bounded lag.`
    In deep, stormy waters, a ship cannot drop a heavy iron anchor down to the
    ocean floor: the seabed is too deep and rigid, and the chain will snap. But
    if the captain drops no anchor at all (full tracking, gain equal to 1),
    every passing wave spins the ship out of control. Instead, the crew deploys
    a submerged cloth sea-anchor ([[Dynamic Re-Anchoring]]
    with a small gain, such as 0.15, giving 0.85 drag): it allows the vessel to
    glide smoothly with the deep ocean current while dampening out the violent
    surface chop, keeping the bow pointed in a steady, safe direction.
