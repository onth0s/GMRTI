## SECTION 3 — The GMRTI Algorithm

### 3a — Overview and Termination Conditions `[STABLE]`

`[PLAIN]` The GMRTI works as a clear diagnostic cycle: map out the starting
concepts, test if the receiver can rebuild the map without guessing, locate any
broken links, and repair them. You stop when understanding is solid enough for
practical work.

**3a.1** The GMRTI algorithm is a recursive diagnostic-and-reconstruction cycle.
    It terminates when one of three conditions is met:

- **3a.1i** *Operational Parking*: the transmission has achieved a comosí of
    sufficient depth for the practical purposes at hand — operationally defined
    by the Operational Action Threshold (§3c.3) as producing functionally
    congruent downstream actions or operational definitions within the specific
    bounded domain.
- **3a.1ii** *[[Epistemic Termination]] (Irreducibility Declaration)*: the
    divergence
    has been localized to the Axiomatic layer and confirmed as irreducible —
    meaning the parties genuinely differ in foundational commitments rather than
    in their understanding of each other (§3f).
- **3a.1iii** *[[Cost-Bounded Termination]]*: the observed rate of divergence
    reduction per unit effort over the last $m$ probes or repair cycles (default
    $m = 3$, recommended range $2\text{–}5$) falls below a DRC-declared rate
    threshold $\gamma_{\min}$ (minimum resolved divergences per unit effort),
    or the session/retry cap $k_{\max}$ is reached. In low-risk domains, a
    weaker comosí may be rationally sufficient even when deeper repair remains
    theoretically possible. This condition prevents the framework from becoming
    self-consuming: a method that cannot say "enough for now" is
    indistinguishable from a method that cannot act. `[STABLE]`

**3a.2** Distinguishing 3a.1i from 3a.1ii is one of the framework's most
    demanding practical challenges. Distinguishing either from 3a.1iii is
    equally important: some transmissions are not unresolved because resolution
    is impossible, but because it is not worth the remaining cost of further
    repair. Neither error — premature Operational Parking leaving latent
    divergence, premature Irreducibility Declaration foreclosing available
    repair, or misidentifying a Cost-Bounded case as one of the other two — is
    trivially avoidable. `[STABLE]`

**3a.3** The GMRTI is not a compiler. A compiler operates on formally specified
    inputs with deterministic rules; the GMRTI's entire raison d'être is that
    such formal specification is unavailable. The compiler metaphor is useful
    precisely where it highlights the iterative, error-surfacing character of
    the process — and must be abandoned where it implies deterministic precision
    the framework structurally cannot provide. `[STABLE]`

Calibrating DRC or navigating termination conditions requires balancing risk
against cost:

```diagram
TITLE: The 5-Stage GMRTI Refinement Cycle
S1["1. Covenant Declaration — Expose topology (Tier 1 cut)"]
S2["2. Generative Reconstruction — Mirror map + Charity bridge"]
S3["3. Divergence Localization — Surface -> Structural -> Axiomatic"]
S4["4. Targeted Repair — Scaffold / Encapsulate / Type"]
PARK("Operational Parking — Action threshold met (§3a.1i)")
COST("Cost-Bounded Exit — Effort exceeds DRC benefit (§3a.1iii)")
S5("5. Irreducibility Declaration — Genuine value difference (§3f)")
S1 --> S2
S2 -->|divergence found| S3
S2 -->|congruent| PARK
S3 -->|repairable| S4
S3 -->|axiomatic impasse| S5
S4 -->|re-verify| S2
S2 -->|cost > benefit| COST
S4 -->|cost > benefit| COST
S5 -->|new bridge (§3f.3)| S2
```

**3a.4 — Tiered DRC and Opportunistic Agnosticism** `[STABLE]`

To balance the cognitive overhead of Rationally Agnostic reconstruction against
the necessity of creative generation, GMRTI defines three operational modes
governed by the Domain Risk Coefficient (DRC), defined on the bounded scale
[0.0, 1.0]:
- **Generative Mode (Drafting)**: DRC is calibrated to minimum (DRC → 0.0),
  enabling maximum interpretive charity. The receiver reads the transmission
  with full natural language assumptions. Verification overhead is zero.
- **Refinement Mode**: DRC is set to moderate levels (DRC ≈ 0.5). Basic path
  redundancy is checked, and core conceptual definitions are marked with Tier 1
  coarse taxonomy.
- **Audit Mode** `[PROVISIONAL]`: DRC is calibrated to maximum (DRC → 1.0).
  Interpretive charity is suspended. The receiver operates under the Mirror
  posture, using only the Minimal Substrate plus a frozen **Mirror Profile**
  declared inside $\Pi$ (specifying permitted base lexicon/syntax, excluded
  domain knowledge, tool access, sampling settings, and session isolation) to
  perform Generative Reconstruction, forcing latent differences to surface for
  repair.
- **Worked Mirror Profile & Ratified $\Pi$ (Dynamic Re-Anchoring Case,
    §6c.4):** *Base lexicon/syntax:* standard English prose + elementary
    algebra/EMA notation (`A_t`, `D_t`, `\lambda`). *Excluded domain
    knowledge:* no prior GMRTI sessions, no external control-theory texts.
    *Tool access:* none (text-only Mirror). *Sampling:* `temperature = 0`,
    stateless fresh context per probe. *Calibration examples:* `§2e.5iii`
    CZP primitive examples. *Ratified $\Pi$:* $\pi_1$ ("Given $A_t = 0.0$,
    $D_t = 1.0$, $\lambda = 0.15$, compute $A_{t+1}$"), $\pi_2$ ("Identify
    which parameter controls adaptation speed vs. reset threshold
    $\Delta_{\text{step}}$").

The framework deliberately leaves the assignment of numerical DRC values to
specific domains un-prescribed. GMRTI is a structural diagnostic instrument for
detecting and repairing semantic divergence, not an arbiter of moral or
political stakes. Deciding whether a domain carries "high" or "low" risk
requires normative value judgments that belong exclusively to the participating
covenants, not to the framework itself.

```table
TITLE: Domain Risk Coefficient (DRC) Operational Modes
| Mode | DRC Range | Interpretive Charity | Mirror Posture |
|---|---|---|---|
| Generative Mode | DRC -> 0.0 | Maximum | Suspended (drafting) |
| Refinement Mode | DRC ~ 0.5 | Moderate | Tier 1 coarse cut + redundancy check |
| Audit Mode | DRC -> 1.0 | Minimal Substrate only | Strict Mirror enforced throughout |
```

```mirror probe
TITLE: Meta-DRC Defaulting & Stake Guard
TARGET: [[3a — Overview and Termination Conditions]]
PROBE: When two parties disagree on the Domain Risk Coefficient (DRC), what prevents a participant from stalling low-risk work by demanding DRC = 1.0?
[x] Defaulting to the highest DRC requires declaring a commensurate failure-cost or boundary stake, else Cost-Bounded Termination or TCA applies. --> Correct: asymmetric risk is protected without enabling unbounded DoS stalling (§3e.1v).
[ ] GMRTI hardcodes numerical DRC values for every domain. --> GMRTI deliberately leaves domain risk ranking to participating covenants (§3a.4).
[ ] The lower DRC always wins to keep friction minimal. --> That would expose high-risk parties to catastrophic failure.

AUTHOR: Meta-DRC defaults to the highest demanded DRC only when backed by a commensurate stake; unbacked 1.0 demands trigger §3a.1iii or §3g.4.
DIVERGENCE: Unconditional max-DRC defaulting creates a DoS vector; unconditional min-DRC creates asymmetric risk failure.
```


### 3b — Stage 1: Covenant Declaration `[STABLE]`
`[PLAIN]` Stage 1 is laying your cards on the table. You list the main ideas you
are using and clearly show how they connect to one another, so the other person
can see what you are building on.

**3b.1** The transmitting party makes explicit the semantic starting conditions
    of their communication. This involves:

- **3b.1i** Identifying the key topological regions in their covenant that the
    transmission will rely upon.
- **3b.1ii** Making explicit, where possible, the edges connecting those regions
    — not just labeling them but describing how they connect to each other and
    to the rest of the covenant.
- **3b.1iii** Flagging any regions the transmitting party suspects may be
    Anchor-Only Subgraphs in the receiving covenant.
- **3b.1iv** Applying Polyphonic Encoding proactively to any recognized or
    declared claim suspected of operating at the Structural or Axiomatic layer —
    providing multiple independent routes to the same semantic destination (and
    applying it retroactively whenever Stage 3 surfaces an unrecognized
    axiom per §2f.4iii).
- **3b.1v** `[STABLE]` Stage 1 mandates *at least* the Tier 1 Coarse Cut
  (Inferential / Causal / Identity / Other) in Refinement and Audit modes
  (moderate-to-high DRC) for initial Covenant Declaration orientation; in
  Generative Mode (low DRC), taxonomy tagging at declaration is optional. Tier 2
  10-type granularity is strictly deferred to Stage 3 JIT-OM divergence
  resolution by default, except under the **Opt-In Upfront Edge-Annotation
  Rule**: an author may proactively annotate key structural claims with Tier 2
  operators in Stage 1 (§2g.7) when shared primitive training warrants
  preemptive disambiguation.


**3b.2** Covenant Declaration is not a demand for agreement. It is a demand for
    *visibility* — bringing the transmitting covenant's architecture to a level
    of explicitness where divergence can be detected rather than assumed away.
    `[STABLE]`

**3b.3** A complete Covenant Declaration is an ideal; in practice, only partial
    declarations are achievable, because any declaration is itself made in
    language, which inherits the metaagnostic condition. The goal is maximum
    achievable explicitness within this constraint. `[STABLE][RECURSIVE]`

### 3c — Stage 2: Generative Reconstruction and Interpretive Charity Calibration `[STABLE]`

`[PLAIN]` Stage 2 has two beats: first, read strictly what is written without
guessing; second, use what you already know to fill in the gaps and write down
every spot where you had to guess.

**3c.1** Stage 2 is structured as a **two-pass explicit assumption-tagging
    discipline** (rather than claiming literal human suspension of involuntary
    top-down language processing):
- **3c.1i (Mirror Audit Pass):** The receiving party audits the transmitting
  party's declared edges strictly against what is written, explicitly tagging
  every inference not directly licensed by the text as an *unstated assumption*
  or structural gap. Because receiver self-report tagging (especially in LLMs)
  cannot reliably observe its own implicit influences, behavioral evidence
  (Path-Stripping Probing, ablations, and cross-model disagreement) strictly
  outranks self-report tagging whenever the two diverge.
- **3c.1ii (Generative Bridging Pass):** Interpretive charity is calibrated to
  the active DRC and applied explicitly. The receiver uses their own covenant's
  topology to build active bridges and scaffolds across the gaps tagged in the
  Mirror Audit Pass. `[STABLE]`

**3c.2 — The Domain Risk Coefficient (DRC)** `[STABLE]`

The required precision of reconstruction scales inversely with interpretive
charity, governed by the DRC:

- **High-DRC Examples (non-normative, per §3a.4)** (e.g., aviation, surgery,
  law, formal logic): interpretive charity approaches zero. Any minor Edge
  Divergence triggers immediate localization and repair before transmission
  proceeds. The Mirror posture is sustained throughout.
- **Low-DRC Examples (non-normative, per §3a.4)** (e.g., casual dialogue,
  early-stage creative brainstorming, arts): interpretive charity is maximized.
  Minor divergences are treated as noise, provided the Operational Action
  Threshold (§3c.3) is met. The Mirror posture is adopted only when a
  divergence becomes operationally significant.

```table
TITLE: Consolidated DRC Operational Parameters (with Interior Rule)
| Parameter | Generative (DRC = 0.0) | Refinement (DRC ~ 0.5) | Audit (DRC -> 1.0) | Interior Rule (0 < DRC < 1) |
|---|---|---|---|---|
| Tolerance $\varepsilon$ (§8b.1) | Unbounded | $[0, 0.10]$ | $0$ | $\text{DRC} \in (0, 0.5)$: Refinement; $(0.5, 1)$: $\varepsilon = 0.2(1 - \text{DRC})$ ($\varepsilon = 0$ if $\ge 0.8$) |
| Edge Taxonomy (§2a.5) | Optional | Tier 1 (4 types) | Tier 1 + Tier 2 JIT-OM (10 types) | Tier 1 for $\le 0.5$; Tier 2 on divergence for $> 0.5$ |
| PSP Regime (§2f.5iv) | None | $K=5$ ($p_{\min}=0.50$ floor; $11/11$ at $p_{\min}=0.75$) | $K=7$ ($p_{\min}=0.50$ floor; $29/29$ at $p_{\min}=0.90$) | Round up to nearest $K$ for target $p_{\min}(\text{DRC})$ |
| Hub Sampling (§2f.5iv) | 0% | Top 20% domain nodes | 100% domain nodes | Linearly interpolate $20\% \to 100\%$ on $[0.5, 1.0]$ |
| Retry Budget $k_{\max}$ (§3e.1) | N/A | Default 3 (range 1–5) | Default 3 (range 1–5) | Fixed per cycle |
| Min Reduction $\gamma_{\min}$ (§3a.1iii) | N/A | $0.05\text{ bits/session}$ | $0.10\text{ bits/session}$ | Declared per cycle in $[0.05, 0.15]\text{ bits/session}$ |
| Path Cap / Utility Gate (§6b.4) | None | Cap 3 (2–4); $\ge 0.25\text{ bits}$ | Cap 3 (2–4); $\ge 0.25\text{ bits}$ | Cap 3; expansion only if gain $\ge 0.25\text{ bits}$ |
| Re-Anchoring $\lambda, \Delta_{\text{step}}$ (§4b.3) | N/A | $\lambda = 0.15, \Delta_{\text{step}} \le 0.176$ | $\lambda = 0.15, \Delta_{\text{step}} \le 0.176$ | Coupled: $\Delta_{\text{step}} \le \lambda / (1 - \lambda)$ |
```

**[[Meta-DRC Divergence]]**: A meta-divergence arises when the communicating
parties disagree on the DRC classification itself (e.g., Party A demands
High-DRC precision while Party B operates under Low-DRC charity). This is
flagged as a Meta-DRC Divergence during Stage 2. When detected, the standard
transmission is paused, and the algorithm redirects to Stage 3 Localization and
Stage 4 Repair of the Meta-DRC. Until a consensus DRC is negotiated, the
protocol default in multi-party settings with an arbiter (§3e.1v) is to enforce
the highest demanded DRC of any participating party, provided the demanding
party declares an auditable, commensurate failure-cost or boundary-condition
stake (in $N=1$ / $N=2$ settings without an arbiter, unresolved Meta-DRC
disputes fall back to Cost-Bounded Termination §3a.1iii). (preventing unbounded
`DRC = 1.0` stalling; see §3e.1v). `[STABLE]` [provisional dependency boundary:
§3e.1v]


**3c.3 — The Operational Action Threshold** `[STABLE]`

Comosí is pragmatically sufficient when the reconstructed semantic clustering
within the receiving covenant produces downstream operational choices,
inferences, or behaviors that are indistinguishable in practical consequence
from those of the transmitting covenant across all declared boundary conditions
of the transmission domain. Under metaagnosticism, "identity of action" does not
assert ontological equivalence; rather, it denotes functional congruence bounded
by the Domain Risk Coefficient (DRC): High-DRC domains demand zero observable
variance in downstream branching logic, while Low-DRC domains tolerate
behavioral divergence that remains within an agreed coordination tolerance.
Alignment of deep axiomatic subgraphs is strictly unnecessary if the operational
interfaces yield compatible outcomes.


**3c.4** [[Generative Reconstruction]] produces two outputs:

- **3c.4i** A *candidate reconstruction* — the receiver's best attempt at
    building the transmitted concept.
- **3c.4ii** A *divergence report* — an explicit account of where the
    reconstruction required assumptions, where it was blocked, which divergence
    type (Anchor-Only Subgraph, Edge Divergence, Temporal Drift) appears to be
    operative, and — where the Edge Taxonomy is applicable — which edge-type
    misattribution, if any, may be in play.
- **Provisional Divergence Report Template:** To make the
    Mirror-to-Generative transition explicitly operational, the
    receiver is encouraged to complete this minimal checklist:
1. **Structural Gaps Detected:** [List gaps]
2. **Primary Divergence Type:** [Anchor-Only / Edge
       Divergence / Temporal Drift]
3. **Edge-Type Guesses (JIT-OM):** [e.g., Sender treats
       as Causal, Receiver sees as Inferential]

### 3d — Stage 3: Divergence Localization `[STABLE]`
`[PLAIN]` Stage 3 is finding the root of the misunderstanding. You fix simple
surface mix-ups first, then deeper structural links, before assuming you
disagree at the deepest level.

**3d.1** Using the divergence report from Stage 2, both parties collaboratively
    identify where specifically in the topological depth structure the
    transmission failed.

**3d.2** Localization proceeds from the surface inward:

- **3d.2i** Surface divergences are identified and resolved first. Their
    resolution may dissolve apparent Structural or Axiomatic divergences that
    were in fact downstream effects of surface failures.
- **3d.2ii** Once Surface divergences are resolved, the process repeats at the
    Structural layer.
- **3d.2iii** Only after exhausting Surface and Structural repairs — or
    triggering the **Axiomatic Escalation Short-Circuit** — does the process
    proceed to the Axiomatic layer, because declaring Irreducibility prematurely
    is one of the framework's most consequential error modes.
- **3d.2iv (Axiomatic Escalation Short-Circuit)**: To prevent greedy local
    patching of surface symptoms caused by a single root clash, if divergences
    recur across $\ge k_{\text{esc}}$ distinct surface sites (default
    $k_{\text{esc}} = 3$, recommended range $2\text{–}5$) sharing a common
    upstream dependency — or if local surface repairs generate mutually
    conflicting constraints — localization short-circuits directly to the
    Structural or Axiomatic layer.

**3d.3** At each layer, the divergence type is identified and named explicitly.
    Naming the type is not merely taxonomic — it determines the appropriate
    repair operation in Stage 4. Where the Edge Taxonomy is operative, naming
    the edge-type misattribution is equally important: it distinguishes cases
    requiring topological repair from cases requiring edge-type negotiation.
    `[STABLE]`

### 3e — Stage 4: Targeted Repair `[STABLE]`
`[PLAIN]` Stage 4 matches the fix to the break: build new bridges where an idea
is missing, draw a boundary around local edits, or agree on what kind of link
connects two ideas.

**3e.1** Each divergence type calls for a distinct topological operation:

- **3e.1i** *Anchor-Only Subgraph Repair (Generative Scaffolding)*: the
    transmitting party cannot hand over a missing cluster. They must map new
    edges outward from the receiver's existing structural subgraphs — building
    bridges from what the receiver already has toward the topological void —
    until the void is filled and functional. This is the most demanding repair
    operation and the one that most requires Polyphonic Encoding: a single
    scaffold path is likely to fail; multiple independent scaffold paths
    increase the probability that at least one takes hold in the receiving
    covenant.
- **3e.1ii** *Edge Divergence Repair (Local Alignment & Encapsulation)*: the
  parties make explicit the different edge-structures each covenant associates
  with the shared label, identify which differences are operationally
  significant for the current transmission, negotiate a local edge-alignment,
  and apply **Boundary-Tracing Encapsulation** (2h) around the repaired subgraph
  (mandatory for Structural and Axiomatic repairs; optional for Surface repairs
  in low-DRC domains where low-friction stopping applies under §3g.3). This
  wrapper attenuates the localized
  meaning-shift's propagation, reducing (though not eliminating) its
  destabilizing impact on the rest of the network (see 2h.3 for holistic
  leakage bounds).
- **3e.1iii** *Edge-Type Misattribution Repair (Type Declaration)*: the parties
    explicitly name the edge-type each is operating with, identify where the
    types diverge, and negotiate a working type-assignment sufficient for the
    transmission's purposes. This is a JIT-OM operation applied at the edge-type
    level rather than the concept-type level.
- **3e.1iv** *Temporal Drift Repair (Archival Reconstruction)*: the encoding
    party's earlier state is audited via the Temporal Stranger protocol (Section
    6c) against **frozen $t_1$ behavioral predictions and worked test cases**
    persisted in durable repository snapshots (such as versioned `specs/` or
    `refinery/snapshots/`, surviving resolved-log purges) — testing internal
    consistency and surfacing drift against frozen outputs rather than assuming
    an uncorrupted $t_1$ oracle.
- **3e.1v** *Meta-DRC Divergence Repair (DRC Negotiation & Defaulting)*
    `[PROVISIONAL]`: The parties pause the primary transmission and explicitly
    negotiate the DRC for the domain (multi-party protocol, deferred beyond the
    Self-Annotation baseline). If consensus cannot be reached, the protocol
    defaults to the highest demanded DRC of any participating covenant,
    provided the demanding party declares a **commensurate failure-cost or
    boundary-condition stake** — operationally defined as an observable,
    independently auditable failure consequence (e.g., safety, regulatory, or
    contractual breach threshold, not an ungrounded scalar) whose estimated cost
    exceeds the Audit-Mode verification cost ($K_{\text{audit}} \cdot
    C_{\text{session}}$ across affected paths, where $C_{\text{session}}$ is the
    declared per-session effort) — adjudicated by the domain's **governance
    authority or neutral arbiter** (an entity or panel ratified by the
    participating covenants to verify boundary-condition stakes without holding
    a unilateral stake in the disputed outcome; falling back to Cost-Bounded
    Termination §3a.1iii if no adjudicator exists, including in $N=1$/$N=2$ v0.9
    scope).
    This prevents asymmetric risk failure (where one party treats an operation
    as low-risk while it carries catastrophic failure risk for another); if a
    party demands `DRC = 1.0` without declaring a commensurate, auditable
    stake, the counterparty may invoke Cost-Bounded Termination (§3a.1iii) or
    TCA (§3g.4). Once the DRC is established, the transmission resumes from
    Stage 2 under the new joint coefficient.
- **3e.1vi** *Relational Operator Regress Terminus*: To prevent the infinite
  regress of tagging metadata, the relational operators defined in 2g.4 are
  structurally non-markable at the content level (preventing meta-tagging of
  tags). Divergence over any of the three core CZP-bootstrapped primitives
  (`[->causal]`, `[->inferential]`, `[->identity]`) triggers re-execution of the
  Covenant Zero Protocol (§2e.5iii) to re-establish operator grounding from the
  Minimal Substrate; divergence over the seven Tier 2 operators is resolved by
  compositional decomposition into those primitives or local JIT-OM negotiation.
  Cost-Bounded Termination (§3a.1iii) is invoked only if CZP itself fails to
  converge.

**Content–Protocol Stratification**: The ten operators govern *content-level*
semantic relations within concept-graphs. To coordinate transmission repair
without triggering an infinite metalanguage regress, the GMRTI algorithm
stratifies protocol actions into a closed set of *performative protocol acts*
operating over the state tuple `(state, pending_proposal, reject_count,
cycle_id, termination_reason)`, where `state` $\in$ `{Active, Under-Review,
Paused, Operational-Park, Terminated, Irreducible}` (initial: `(Active, none, 0,
1, none)`) with a cycle-level retry budget $k_{\max} \ge 1$ (default
$k_{\max} = 3$, recommended range $1\text{–}5$, tracking cumulative rejections
across the current `cycle_id` rather than resetting on interleaved accepts):
- `propose(target, edge_type)`: `Active -> Under-Review` (sets
  `pending_proposal` to candidate repair or edge typing).
- `accept(proposal)`: `Under-Review -> Active` (ratifies `pending_proposal`,
  clears `pending_proposal = none`, and preserves `reject_count`).
- `reject(proposal)`: increments `reject_count` **before** checking the budget
  and clears `pending_proposal = none`; if `reject_count < k_max` after
  incrementing, returns `Under-Review -> Active` (triggering alternative
  routing); if `reject_count >= k_max`, transitions to `Terminated` with
  `termination_reason = budget_exhausted` (§3a.1iii). Exhausting `k_max` never
  directly implies `Irreducible`.
- `pause(scope)`: `Active | Under-Review -> Paused` (clears any
  `pending_proposal = none` as suspended; halts primary traversal for
  localized diagnostic probe).
- `resume()`: `Paused -> Active` (restores traversal after diagnostic probe).
- `default(drc_level)`: `Under-Review | Paused -> Active` (clears
  `pending_proposal = none`; enforces highest staked DRC upon unresolved
  meta-dispute).
- `park()`: `Active | Under-Review -> Operational-Park` (clears
  `pending_proposal = none`; exits cleanly when reconstructed comosí meets the
  Operational Action Threshold per §3a.1i).
- `declare_irreducible(mutual_confirmation, evidence_package)`: `Active |
  Under-Review -> Irreducible` (requires `mutual_confirmation == true` and
  complete `evidence_package` per §3f.1; exits to Stage 5).
- `terminate_budget(reason)`: `Active | Under-Review | Paused -> Terminated`
  (sets `termination_reason` $\in$ `{budget_exhausted,
  adversarial_non_compliance}` per §3a.1iii / §3g.4).
- `reopen()`: `Operational-Park | Irreducible | Terminated -> Active`
  (increments `cycle_id`, resets `reject_count = 0` and `termination_reason =
  none` per §3f.3; **disallowed** from `Terminated` when
  `termination_reason == adversarial_non_compliance` without governance/arbiter
  override).

Because protocol commands perform state-transitions rather than asserting
truth-claims about semantic edges, they relocate semantic judgment to auditable
state-transition preconditions grounded in the Minimal Substrate rather than
open-ended metalanguage, avoiding infinite tagging regress without resort to
dogmatic fiat. `[STABLE]` [provisional dependency boundary: §3g.4]

```table
TITLE: Content–Protocol Stratification State Machine
| Performative Act | Transition | Condition / Guard |
|---|---|---|
| `propose(target, edge_type)` | Active -> Under-Review | Sets `pending_proposal` |
| `accept(proposal)` | Under-Review -> Active | Ratifies `pending_proposal`; clears it; preserves `reject_count` |
| `reject(proposal)` | Under-Review -> Active / Terminated | Clears `pending_proposal`; increments `reject_count`; if `>= k_max`, `Terminated` (`termination_reason = budget_exhausted`) |
| `pause(scope)` | Active / Under-Review -> Paused | Clears `pending_proposal`; halts primary traversal |
| `resume()` | Paused -> Active | Restores traversal after diagnostic probe |
| `default(drc_level)` | Under-Review / Paused -> Active | Clears `pending_proposal`; enforces highest staked DRC |
| `park()` | Active / Under-Review -> Operational-Park | Clears `pending_proposal`; Operational Action Threshold met (§3a.1i) |
| `declare_irreducible(mutual_confirmation, evidence_package)` | Active / Under-Review -> Irreducible | Requires `mutual_confirmation` + §3f.1 `evidence_package` |
| `terminate_budget(reason)` | Active / Under-Review / Paused -> Terminated | Sets `termination_reason` (`budget_exhausted` or `adversarial_non_compliance`) |
| `reopen()` | Operational-Park / Irreducible / Terminated -> Active | Increments `cycle_id`, resets `reject_count = 0`; blocked if `termination_reason == adversarial_non_compliance` without arbiter |
```



**3e.2** Repair operations do not aim at permanent covenant merger. The goal is
    a locally calibrated comosí — sufficient for the transmission at hand,
    explicitly acknowledged as bounded, and not assumed to generalize beyond the
    established domain. `[STABLE]`


### 3f — Stage 5: Irreducibility Declaration `[STABLE]`
`[PLAIN]` Stage 5 is an honest stalemate: if you have tested every repair down
to bedrock and still disagree, you name it as a real difference in foundational
commitments or values rather than a wording mix-up.

**3f.1** If localization reaches the Axiomatic layer and both parties positively
    confirm incompatible foundational premises after exhausting Surface,
    Structural, and mandatory Axiomatic Polyphonic Encoding repairs, an
    Irreducibility Declaration is issued: a formal acknowledgment that the
    divergence is not a transmission failure but a genuine difference in
    foundational commitments (logical, ontological, epistemological, or value
    axioms). Mere exhaustion of the retry budget $k_{\max}$ produces
    Cost-Bounded Termination (§3a.1iii), not Irreducibility. A valid declaration
    requires an explicit **evidence package**: Surface/Structural repairs
    attempted, polyphonic paths tested, Path-Stripping Probe results, and
    mutually ratified statements of the incompatible axiomatic premises.

**3f.2** The Irreducibility Declaration has significant practical consequences:
    `[PROVISIONAL]`

- **3f.2i** It redirects the conversation from repair toward negotiation — the
    question shifts from "how do we understand each other" to "how do we coexist
    given that we do not and cannot fully understand each other."
- **3f.2ii** It prevents the corrosive cycle of arguments that persist not
    because resolution is impossible but because the parties have not
    distinguished miscommunication from genuine value conflict. This is the
    GMRTI's primary contribution to the GMCR.
- **3f.2iii** It is the entry point for the GMCR properly speaking.

**3f.3** The Irreducibility Declaration is itself provisional and revisable. New
    conceptual tools, new bridge-concepts, or new Polyphonic Encoding approaches
    introduced after the declaration may dissolve what appeared irreducible. The
    declaration marks a current epistemic limit, not a permanent metaphysical
    fact. `[STABLE][RECURSIVE]`

```mirror probe
TITLE: Irreducibility Declaration
TARGET: [[3f — Stage 5: Irreducibility Declaration]]
PROBE: What does an Irreducibility Declaration signify at Stage 5?
[ ] A permanent metaphysical impossibility that can never be revisited. --> Declarations are provisional and revisable if new bridges emerge (§3f.3).
[ ] That Surface and Structural repairs were skipped to save time. --> Localization must exhaust Surface and Structural layers first (§3d.2).
[x] A formal acknowledgment that the divergence is a genuine difference in axiomatic commitments rather than a wording mix-up, handing off to GMCR. --> Correct: accurate disagreement is the entry point for GMCR (§3f.1–2).

AUTHOR: Stage 5 distinguishes genuine value divergence from miscommunication, redirecting from semantic repair to negotiation (GMCR).
DIVERGENCE: Treating irreducibility as permanent dogma or issuing it prematurely blocks discoverable repairs.
```

### 3g — Stopping Principle and Cost Control `[STABLE]`
`[PLAIN]` Don't polish forever. Stop refining once the extra effort costs more
than the remaining risk of misunderstanding.

**3g.1** Recursive refinement is not meant to continue indefinitely. Because
    undetected divergence is unavailable ex-ante under the metaagnostic
    posture, a GMRTI process uses an **empirical rate-of-reduction stopping
    rule**: stop when the observed divergence reduction per unit effort
    (resolved
    probes or edge divergences divided by effort spent) over the last $m$ probes
    or repair cycles (default $m = 3$, range $2\text{–}5$) falls below a
    DRC-declared rate threshold $\gamma_{\min}$, or when the effort budget
    (time, friction, or $k_{\max}$) is exhausted. Across a full multi-claim
    treatise, total verification cost scales linearly as $\sum_i K_i \cdot m_i$
    (e.g., $\sim 750\text{–}2,300$ sessions for $\sim 100$ claims under full
    Audit Mode), so full Audit-Mode sweeps are reserved for High-DRC core
    invariants while Refinement Mode targets priority claims. Under stochastic
    Path-Stripping
    Probing (§2f.5iv) with $1\text{–}3$ polyphonic paths per claim and $K = 5$
    (Refinement) or $K = 7$ (Audit) sessions per path, verification cost scales
    at $5\text{–}15$ (Refinement) or $7\text{–}21$ (Audit) stateless sessions
    per audited claim (up to $15\text{–}21$ at the 3-path cap), bounding
    treatise-wide budgeting explicitly.

**3g.2** This principle is not a retreat from rigor. It is a way of preserving
    rigor against self-consuming refinement. A framework that can never say
    "enough for now" becomes indistinguishable from a framework that cannot act.
    `[STABLE]`

**3g.3** The stopping principle is especially important in low-DRC domains,
    where over-explication can destroy the very coordination it aims to improve.
    In those domains, the goal is not maximal reconstruction depth; it is
    sufficient reconstruction with minimal friction. `[PROVISIONAL]`

**3g.4 — Adversarial Threat Model: Adversarial Non-Compliance and Topological
Consistency Audit** `[PROVISIONAL]` [provisional dependency boundary: §8b.1]

The stopping principle assumes cooperative participants. In adversarial or
asymmetric multi-party settings (deferred beyond the Self-Annotation baseline),
the protocol encounters **Adversarial Non-Compliance**: participants who exploit
interpretive charity by declaring mutually exclusive edge-pairs (`[->excludes]`)
in formalized declarations, manufacturing spurious irreducibility to block
coordination, demanding unbacked `DRC = 1.0` to stall low-risk work, or
persistently rejecting valid isomorphic repairs. To bound adversarial
exploitation without treating ordinary natural-language ambiguity as a compiler
error (§3a.3), the GMRTI deploys the **Topological Consistency Audit (TCA)**,
executed by either participating party or a designated neutral auditor:
- **TCA Verification**: A structural check over *explicitly formalized*
  subgraphs (respecting §3a.3: GMRTI is not a compiler for natural language)
  that flags: (a) conflicting `[->excludes]` pairs via paraconsistent MUC
  isolation (§1a.6); (b) Boundary-Tracing Encapsulation (§2h) interface
  invariant violations; (c) spurious irreducibility declarations lacking
  exhausted Surface/Structural repairs or a complete §3f.1 evidence package;
  (d) unbacked `DRC = 1.0` demands lacking an auditable §3e.1v failure-cost
  stake; and (e) documented refusal of candidate repairs that pass the party's
  own declared operational probes when the party also refuses to declare a new
  distinguishing probe or boundary condition where the repair fails.
- **Enforcement & Appeal**: If a participant maintains contradictory formalized
  `[->excludes]` declarations after MUC isolation, persists in spurious
  irreducibility or unbacked `DRC = 1.0` demands, or repeatedly rejects
  isomorphic repairs verified by TCA without supplying a distinguishing boundary
  condition, they receive one appeal opportunity to supply a distinguishing
  probe or auditable stake; if none is supplied, the protocol records
  Adversarial Non-Compliance and terminates cooperative exchange via
  `terminate_budget(adversarial_non_compliance)` under Cost-Bounded Termination
  (§3a.1iii), preventing repeated ungrounded rejection loops.
