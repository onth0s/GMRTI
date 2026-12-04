## SECTION 1 — The Problem the GMRTI Addresses

### 1a — The Fundamental Transmission Problem
`[PLAIN]` Every idea lives inside the person who had it. Moving it to someone
else is not copying — it is reconstruction. The receiver has to rebuild your
idea from the signals you send, using their own inner dictionary, which is never
quite the same as yours.

**1a.1** Every idea `[->identity]` is a working configuration of relational
    edges `[->mereological]` within a semantic covenant. `[STABLE]`

**1a.2** As an empirical working premise, distinct experiential histories
    `[->causal]` produce non-identical semantic covenants, because each covenant
    is shaped by a distinct sequence of experience, reflection, and linguistic
    inheritance accumulated over time. `[STABLE]`

**1a.3** Transmission of an idea from one covenant to another `[->inferential]`
    requires *reconstruction* (signal decoding `[->procedural]` edge mapping) by
    the receiving covenant: building an approximation of the original
    configuration using only the signals available at the boundary between
    covenants: language, gesture, symbol, artifact. `[STABLE]`


**1a.4** The signals available at that boundary are themselves ambiguous,
    because the symbols used to encode an idea within one covenant carry no
    guarantee of identical decoding within another. This is the
    [[Metaagnosticism|metaagnostic]]
    condition applied to communication: context-free, probe-independent
    certainty across unbounded future contexts is treated as operationally
    unavailable (even though finite-probe indistinguishability relative to a
    frozen suite $\Pi$ remains attainable). `[STABLE][RECURSIVE]`

- **1a.4i — The Sealed Map Bag Allegory** `[ALLEGORY: METAAGNOSTICISM]`
  `[STABLE]`
    `Route: two hikers comparing sketches through a fog -> matching landmarks on
    tested trails without ever seeing inside each other's bags.`
    Two hikers trying to meet in thick fog can call out turns and check whether
    they pass the same bridges and signposts, without ever being able to open
    each other's backpacks to compare the exact maps drawn inside.
    [[Metaagnosticism|Metaagnosticism]] means never pretending you have seen
    inside the other person's bag — only testing whether the landmarks you both
    reach match well enough for the trail ahead.

**1a.5** All apparent understanding is therefore a *comosí*: a functional
    overlap sufficient for practical coordination within a bounded domain, but
    not a guarantee of semantic identity. The comosí may hold perfectly within
    its established domain and collapse entirely when conditions change.
    `[STABLE]`

```diagram LR
TITLE: The Fundamental Transmission Boundary
CT["Transmitting Covenant C_T — Semantic configuration"]
SIG["Ambiguous Surface Signal S — Language, gesture, artifact"]
CR["Receiving Covenant C_R — Reconstruction under metaagnosticism"]
COM("Comosí — Functional overlap within bounded domain")
CT -->|encodes| SIG
SIG -->|reconstructed by| CR
CR -->|yields| COM
```

```mirror probe
TITLE: Comosí vs. Semantic Identity
TARGET: [[1a — The Fundamental Transmission Problem]]
PROBE: When two covenants achieve a stable comosí in everyday coordination, what has actually been established?
[x] Their distinct topologies overlap functionally enough for the current bounded domain, without guaranteeing identity if conditions shift. --> Exact: comosí is bounded functional sufficiency, not topological identity.
[ ] Both covenants now hold identical internal edge-topologies for the shared terms. --> That confuses practical overlap with structural identity (§1a.5).
[ ] They have eliminated semantic entropy to zero across all contexts. --> Metaagnosticism treats probe-independent certainty across unbounded contexts as operationally unavailable (§1a.4, §1a.6).

AUTHOR: Comosí is functional sufficiency within a bounded domain, not guaranteed identity of underlying edge-structure.
DIVERGENCE: Treating comosí as identity leaves both parties blind when novel boundary conditions expose hidden divergence.
```

- **1a.5i — The Commercial Purchase Allegory** `[ALLEGORY: COMOSÍ]`
    `Route: customer bills <-> shopkeeper bread -> bounded exchange despite
    diverging concepts of money/fairness.`
    A customer walks into a corner shop and buys a loaf of bread. She hands over
    the
    asked-for bills and walks out with the bread. Everything goes smoothly,
    even if the two people have completely different ideas about what "money"
    or "fairness" really means. Because their words and actions fit together
    well enough for buying bread, it works *as if*
    ([[Comosí|comosí]])
    they shared the exact same [[Semantic Covenant|inner dictionary]].
- **1a.5ii — The Living Room vs. Art Gallery Allegory**
    `[ALLEGORY: COMOSÍ-BOUNDARY]`
    `Route: living room wall/shelf heuristics -> museum floor/ceiling
    counterexamples -> hidden divergence exposed.`
    Two friends in a living room easily agree on
    what is a "painting" (hung on the wall) and what is a "sculpture" (placed
    on a shelf). At home, their meanings match well enough for everyday
    conversation ([[Comosí|comosí]]). Later that afternoon, they
    visit a modern art museum where paintings sit on the floor and sculptures
    hang from the ceiling. Suddenly they argue over which is which — showing
    that their definitions only seemed identical inside the living room, until
    conditions changed and exposed the hidden
    [[Divergence|divergence]].

**1a.6 — Semantic Entropy as the Adversarial Target** `[STABLE]` [provisional
dependency boundary: §8b.1]

`[PLAIN]` The more ways a message can be misread, the higher its "confusion
score." The GMRTI's main job is to lower that score — not to zero, which is
impossible, but low enough for the task at hand.

The fundamental transmission problem can be restated precisely using the concept
of Semantic Entropy. A transmission event begins with the transmitter encoding a
semantic configuration — a specific topological region of their covenant — into
a surface signal. That signal reaches the receiver carrying high semantic
entropy: many non-identical edge-configurations in the receiving covenant remain
compatible with what was transmitted. The receiver selects one of these
configurations — typically without awareness that selection is occurring — and
treats it as the transmitted content.

We formalize Semantic Entropy $H_s(S \mid \Pi, P)$ of a consistent surface
signal $S$ relative to a receiving covenant, a **mutually ratified, frozen,
add-only operational probe suite $\Pi$**, and a domain-plausible prior
distribution $P([G_R])$ over distinct functional equivalence classes $[G_R]$
compatible with $S$ ($|\{[G_R]\}| \ge 1$). Under the §8b.1 quotient, a
configuration $G$ satisfies $S$ ($G \models_{\Pi} S$) iff every behavioral
constraint in $S$ is consistent with the $\Pi$-probe responses licensed by $G$
(if $S$ introduces a distinction outside $\Pi$, $\Pi$ is expanded before
freezing), and a class $[G_R]$ is compatible with $S$ iff at least one
representative $G \in [G_R]$ satisfies $S$:
$$H_s(S \mid \Pi, P) = -\sum_{[G_R] \text{ compatible with } S} P([G_R] \mid S) \log_2 P([G_R] \mid S)$$
Where a domain-plausible prior $P$ is unavailable, unweighted Hartley entropy
$H_{\max}(S \mid \Pi) = \log_2 |\{[G_R] : [G_R] \text{ is compatible with } S\}|$
serves as the uniform-prior upper bound (worst-case ceiling). Under constraint
accumulation ($S_1 \subseteq S_2$, preserving satisfiability), the Hartley
ceiling $H_{\max}(S \mid \Pi)$ is monotonically non-increasing; prior-weighted
Shannon entropy $H_s(S \mid \Pi, P)$ is guaranteed to decrease only **in
expectation** over a new constraint (non-negative mutual information), as a
specific constraint eliminating a high-prior class can locally increase $H_s$
even while $H_{\max}$ contracts. To prevent **probe-suite trivialization**
(where a coarse $\Pi$ artificially collapses distinct topologies into one class
so $H_s \to 0$), probe-suite adequacy is separated from signal clarity: the
receiver or auditor retains the right to inject distinguishing probes up to DRC
coverage before freezing $\Pi$ for a cycle (dropping or weakening probes
mid-cycle is invalid; expanding $\Pi$ monotonically refines or increases $H_s$).
Because expanding $\Pi$ across cycles can raise $H_s$ or $H_{\max}$ even as
understanding improves, **cross-cycle comparisons** (including §3a.1iii
convergence-rate checks) must evaluate against a fixed reference suite
$\Pi_{\text{ref}}$ or normalize by $\log_2 |\mathcal{C}(\Pi_{\text{ref}})|$.

When $|\{[G_R]\}| = 0$ globally (**Signal Contradiction / Unsatisfiability**),
$H_s$ is undefined rather than zero; instead of halting in classical global
collapse, the protocol applies **paraconsistent containment** — isolating a
**Minimal Unsatisfiable Core (MUC)** and maximal consistent subsets (MCS) so the
local contradiction hands off directly to Stage 3/4 [[Divergence Localization]]
and [[Targeted Repair]] while leaving consistent regions intact.

Because direct measurement of $H_s(S \mid \Pi, P)$ is constrained by
metaagnosticism, we operationalize it via the **Behavioral Convergence Proxy
(Path-Count Metric)**: the number of independent Polyphonic Encoding paths that
must be successfully reconstructed and verified by the receiver before they
reach the Operational Action Threshold [provisional dependency boundary: §8b.1].
For a single pair of covenants $(C_T, C_R)$, this path count measures pairwise
reconstruction divergence (analogous to Shannon cross-entropy under prior $P$),
not intrinsic signal entropy directly: if each independent non-void path
exhibits *filtering independence* — eliminating a constant fraction $1 - 1/k$ of
remaining compatible *classes* by count per path ($k > 1$, which topological
route-independence alone does not guarantee) — the required path count scales as
$O(H_{\max}(S \mid \Pi) / \log_2 k)$ under the Hartley ceiling; if each path
instead eliminates a fraction $1 - 1/k$ of remaining *probability mass* outside
the true class $[G^*]$ under prior $P$, the count tracks
$-\log_2 P([G^*]) / \log_2 k$. Because correlated paths and Anchor-Only
Subgraphs inflate the count while lucky comosí deflates it, the metric is a
**two-sided (confounded) estimator** rather than a strict bound; it converges to
a reliable estimator only when evaluated under minimal interpretive charity
(Audit Mode, DRC → 1.0) along combined Path-Stripping Probes (§2f.5iv) against
the ratified probe suite $\Pi$. Under those controlled Audit-Mode conditions
(with correlated paths and lucky comosí excluded), a high path count serves as a
diagnostic indicator of high initial semantic entropy relative to $\Pi$.
`[PROVISIONAL]`

- **Worked Toy Calculation ($H_s(S \mid \Pi, P)$):** Suppose four candidate
  topologies $\{[G_1], [G_2], [G_3], [G_4]\}$ are distinguishable by a 2-probe
  suite $\Pi = \{\pi_1, \pi_2\}$:
- Under a **uniform prior** $P = (0.25, 0.25, 0.25, 0.25)$, a signal $S_0$
    compatible with all four yields
    $H_s = -\sum 0.25 \log_2 0.25 = 2.0\text{ bits}$;
    adding a polyphonic constraint $S_1$ that eliminates $[G_3], [G_4]$ leaves
    $\{[G_1], [G_2]\}$ with $H_s = 1.0\text{ bit}$.
- Under a **skewed plausibility prior** $P = (0.70, 0.20, 0.05, 0.05)$ where
    $[G_3], [G_4]$ are contrived "grue"-like readings,
    $H_s(S_0 \mid \Pi, P) \approx 1.26\text{ bits}$ (bounded above by Hartley
    $H_{\max} = 2.0$), and eliminating $[G_3], [G_4]$ contracts
    $H_s(S_1 \mid \Pi, P)$ to
    $-\frac{7}{9}\log_2\frac{7}{9} - \frac{2}{9}\log_2\frac{2}{9} \approx 0.76\text{ bits}$.
  When $P$ is unavailable, $H_s$ can also be estimated empirically by sampling
  $K$ stateless reconstructions under a frozen Mirror Profile (§3a.4),
  clustering by $\Pi$-behavior, and computing empirical entropy with a
  small-sample (e.g., Miller–Madow) bias correction.

The GMRTI's central purpose is the controlled reduction of semantic entropy —
monotonically contracting the Hartley ceiling $H_{\max}(S \mid \Pi)$ and
reducing prior-weighted $H_s(S \mid \Pi, P)$ in expectation by progressively
constraining the space of consistent receiving-covenant configurations until the
residual divergence is either negligible for the transmission's purposes, or
explicitly locatable and typeable when it is not. This is not absolute,
$\Pi$-independent entropy elimination across all future contexts —
metaagnosticism treats context-free certainty as operationally unavailable (even
where $\Pi$-relative entropy $H_s(S \mid \Pi, P)$ contracts to zero under a
finite probe suite $\Pi$ at $\varepsilon = 0$) — but entropy management:
bringing the receiving covenant's configuration into a neighborhood of the
transmitting covenant's configuration that is close enough for the work at hand.

This framing clarifies why natural language's high-entropy character is not
merely a stylistic inconvenience. Natural language is expressive precisely
because it is high-entropy: a word can mean many things to many covenants. This
is generative for poetry, metaphor, and creative connotation. It is structurally
dangerous for transmission of concepts whose downstream operational consequences
diverge sharply depending on which configuration the receiver selects. The GMRTI
does not propose to replace natural language's expressive entropy with formal
poverty. It proposes to selectively reduce entropy for the nodes and edges that
matter most in a given transmission context, leaving expressive richness intact
elsewhere. `[STABLE]`

```mirror probe
TITLE: Signal Contradiction vs. Zero Entropy
TARGET: [[1a — The Fundamental Transmission Problem]]
PROBE: What does |{[G_R]}| = 0 signify in the Semantic Entropy model?
[ ] Zero semantic entropy (perfect univocal transmission). --> Zero entropy corresponds to |{[G_R]}| = 1, a single compatible class.
[ ] An Anchor-Only Subgraph with no internal edges. --> Anchor-Only Subgraphs still admit many compatible completions.
[x] Signal Contradiction / Unsatisfiability — no receiving configuration is consistent with the signal. --> Correct: an empty compatible set is contradiction, not clarity.

AUTHOR: H_s(S) = 0 requires |{[G_R]}| = 1; an empty set |{[G_R]}| = 0 denotes Signal Contradiction / Unsatisfiability (§1a.6).
DIVERGENCE: Conflating 0 compatible topologies with 0 bits of ambiguity mistakes contradiction for precision.
```


### 1b — Why This Problem Is Not Merely Academic
`[PLAIN]` Misunderstanding is not just uncomfortable — it is dangerous at scale.
When people think they agree but actually don't, no amount of good intentions
will stop the plan from falling apart at the worst possible moment.

**1b.1** If transmission is always approximate and the degree of approximation
    is in principle unknowable without deliberate investigation, then:
    `[STABLE]`

- **1b.1i** Arguments that appear to be about substantive disagreements may in
    fact be about undetected transmission failures — the parties disagree about
    words, not things, without knowing it.
- **1b.1ii** Agreements that appear genuine may rest on comosí overlaps that
    will collapse under novel conditions, producing unexpected conflict
    precisely when coordination is most needed.
- **1b.1iii** Knowledge accumulated within one community may be effectively
    inaccessible to another not because it is hidden, but because the
    transmission medium — shared language, shared conceptual scaffolding — is
    insufficient to carry it.

**1b.2** These failure modes scale. At the individual level they produce
    miscommunication. At the community level they produce ideological
    fragmentation. At the civilizational level they produce the coordination
    failures that constitute the GMRTI's ultimate target domain. `[PROVISIONAL]`

**1b.3** The GMRTI's foundational thesis: a systematic method for locating and
    repairing transmission failures is a prerequisite for accurate attribution
    of
    residual conflict in any General Method for Conflict Resolution, because
    without it, conflict resolution cannot isolate resolvable miscommunication
    from non-semantic conflict drivers — including genuine axiomatic
    disagreements (logical, ontological, epistemological, or value commitments),
    empirical/evidential disputes, zero-sum material scarcity, and strategic
    incentive traps. `[STABLE]`

### 1c — The Three Transmission Modes `[STABLE]`

`[PLAIN]` Misunderstanding happens across three scales: talking to your own
future self through old notes ([[Temporal Stranger]]), talking to another person
right now, and translating ideas between whole communities
([[Federated Graph]]). The GMRTI starts with notes to yourself first because it
is the safest place to practice before scaling up.

The GMRTI must address transmission across three structurally distinct modes
with a single unified algorithmic skeleton:

**1c.1 — Self-to-Future-Self Transmission** A thinker at time *t₁* attempts to
transmit an idea to their own future state at time *t₂*. The primary failure
mode is [[Temporal Drift Divergence]]: the author's covenant has changed between
encoding and decoding such that the originally intended edge-structure is no
longer recoverable from the encoded signal. The Temporal Stranger
operationalization (Section 6c) directly addresses this mode. This mode is
established as the canonical baseline sandbox for v0.9 under the practice of
**[[Self-Annotation]]**: applying GMRTI's Covenant Declaration, edge-typing, and
temporal-anchoring checks to one's own notes and artifacts as a single
practitioner.

**1c.2 — Self-to-Other Transmission** A thinker attempts to transmit an idea to
a contemporaneous other. This is the classical communication problem, understood
metaagnostically: as reconstruction across covenant difference rather than
transfer of identical content.

**1c.3 — Community-to-Community Transmission** A community's accumulated
knowledge, values, or frameworks is transmitted to another community with a
different collective covenant. This is the problem of ontological translation —
the target community may lack not just the words but the conceptual
infrastructure to receive the transmission. The Federated Graph model (Section
2d) addresses this mode's structural complexity [provisional dependency
boundary: §2d].

**1c.4 — Developmental Ordering** To prevent over-generalization and manage
cognitive overhead, the GMRTI mandates a strict developmental ordering:
Self-Annotation (Self-to-Future-Self) serves as the initial sandbox to generate
and test conceptual primitives; Community-to-Community (**Constitutional
Drafting**: multi-stakeholder formalization of shared institutional rules and
[[Artifact Anchor|Artifact Anchors]], §2d) [provisional dependency boundary:
§2d] then formalizes these primitives; which are subsequently simplified for
real-time Self-to-Other dialogue (**GMRTI-Mediated Dialogue**: conversational
repair using Tier 1 coarse tags and lightweight operational probes). The
framework's operational complexity is scoped accordingly: v0.9 targets
Self-Annotation only, where the cognitive overhead is borne by a single
practitioner with full access to their own covenant. Scaling to real-time
dialogue requires a simplified subset whose specification is deferred until the
Self-Annotation validation is complete. **N=1 to N≥2 Transfer Boundary:** The
single-practitioner sandbox is conjectured to transfer core structural
primitives (edge-typing, local divergence taxonomy, and temporal anchoring) to
multi-party settings because both modes decode textual artifacts under temporal
or interpersonal covenant drift; however, multi-party negotiation protocols
(`§2d`, `§3e.1v`, `§3g.4`, `§7d`) introduce strategic incentives and
unobservable priors not present at $N=1$, and remain `[PROVISIONAL]`/`[OPEN]`
until validated beyond Self-Annotation. **v0.9 Falsification & Baseline
Criterion:** While $N=1$ Single-Cue PSP is advisory (`[OPEN]`, §2f.5iv),
Self-Annotation artifacts are empirically evaluated under Fresh-Session
isolation where stateless LLM receivers (under a fixed Mirror Profile §3a.4) and
a naive human cohort act as a **declared proxy for the future self ($t_2$
Temporal Stranger)** who has lost episodic recall of $t_1$. Self-Annotation is
empirically disconfirmed if, in a pre-registered comparative trial ($n \ge 30$
invariants with frozen $t_1$ behavioral predictions across four arms: bare
notes, plain-text rationale comments, GMRTI-annotated, and a shuffled-annotation
control), the GMRTI arm fails to demonstrate superiority over both the
rationale-comment and shuffled controls on primary endpoint (1) agreement with
frozen $t_1$ predictions (paired exact test, one-sided $\alpha = 0.05$ with
Holm–Bonferroni correction across the two primary contrasts, minimum target
effect $\ge +15$ percentage points) or secondary endpoint (2) seeded-error
localization time (Wilcoxon signed-rank), while maintaining non-inferiority on
(3) net verification cost (total author plus verifier minutes per invariant).
`[OPEN]`

```table
TITLE: Three Transmission Modes & Developmental Ordering
| Mode | Primary Failure Risk | Operationalization | v0.9 Scope |
|---|---|---|---|
| Self-to-Future-Self (§1c.1) | Temporal Drift Divergence | [[Temporal Stranger]] / Self-Annotation | Canonical Sandbox |
| Community-to-Community (§1c.3) | Ontological / Anchor Deficit | [[Federated Graph]] & [[Artifact Anchor]] | Formalization Target |
| Self-to-Other (§1c.2) | Reconstruction Divergence | GMRTI-Mediated Dialogue | Deferred Subset |
```
