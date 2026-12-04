## SECTION 2 — Foundational Architecture: The Topological Network Model

### 2a — The Edge-Primacy Structure of Meaning `[STABLE]`
`[PLAIN]` A word has no meaning on its own — meaning comes entirely from how it
connects to other words and ideas. Change the connections, and you change what
the word means, even if the word itself stays the same.

**2a.1** As an operational modeling convention (independent of any deeper
    ontological commitment in §2a.4ii), a semantic covenant is represented as a
    **typed, weighted directed hypergraph** in which directed hyperedges —
    written in convenience incidence notation as $e = (\text{src}, \text{dst},
    \tau, w_s, w_c)$ — encode meaning-carrying relations of type $\tau$ with
    optional salience $w_s \in [0, 1]$ and confidence $w_c \in [0, 1]$ between
    conceptual regions. Hyperedges natively express $n$-ary relations (such as
    *between* in §5a.1v), context-conditioned edges ("A causes B given C"), and
    higher-order edges over edge-sets, with binary directed edges as the common
    2-ary special case. `[STABLE]`

**2a.2** **Ontologically, meaning `[->mereological]` resides in relational
    edges,
    where an edge-cluster of sufficient density `[->identity]` — measured by
    normalized internal-to-boundary edge cohesion $\rho = |E_{\text{int}}| /
    (|E_{\text{int}}| + |E_{\text{ext}}|)$ — constitutes the concept rather than
    an isolated atom.** A concept is not a self-subsistent semantic
    particle; it is a localized stability in a relational network. The label
    attached to that region is a handle, not a container of meaning in itself.
    `[PROVISIONAL][RECURSIVE]`


**2a.3** This avoids the substantialist temptation: we are not positing a realm
    of Platonic concepts that language imperfectly points at. We are positing a
    network of relations, and "concepts" are simply the regions of that network
    that have achieved sufficient internal density to be worth labeling.
    `[PROVISIONAL]`

**2a.4 — The Edge-Grounding Resolution** `[PROVISIONAL]`

The topological model raises an immediate regress: if nodes are merely clusters
of edges, then edges must connect *something* — and that something appears to
reintroduce the node under a different name. This is resolved as follows:

- **2a.4i** Edges do not connect nodes in the sense of requiring pre-existing
    node-entities at their termini. Edges are *primitive relational events* from
    which all structure is built. What we call a node is an emergent density in
    the edge-field, not an input to it.
- **2a.4ii** The formal grounding is **pure-relational (morphism-first)**, as
    in object-free category theory: morphisms (relational events) are primitive
    and compose with one another, while "nodes" are treated post-hoc as
    equivalence classes / identity bundles of co-occurring morphisms — requiring
    no pre-existing coordinate manifold or substrate of substantialist atoms
    (full categorical construction deferred). `[PROVISIONAL]`
- **2a.4iii** This means the edge-primacy claim is not viciously circular
    (inheriting §2a.4ii's provisional boundary). The
    edges are not "between" pre-existing nodes; nodes are post-hoc labels for
    regions where edges have become sufficiently dense and stable to warrant
    naming. The naming is a convenience for transmission — it becomes a source
    of transmission failure when the label is mistaken for the thing itself.
- **2a.4iv — The Whirlpool in the River Allegory** `[ALLEGORY: EDGE-PRIMACY]`
    `Route: moving water currents (relational edges) -> emergent whirlpool swirl
    (node label).`
    A whirlpool in a river is not an object that someone dropped into the water
    which then causes the water to rotate. It is simply what happens when
    rushing water forces meet, push against each other, and spin. The swirl (the
    noun, or node) is created entirely by the moving currents (the relations,
    or [[Edge Taxonomy|edges]] inside a
    [[Semantic Covenant|semantic covenant]]). Naming the whirlpool
    gives us a convenient word to point at, but treating it as a solid object
    independent of the river's moving forces is a mistake.

```mirror probe
TITLE: Edge-Primacy vs. Substantialist Nodes
TARGET: [[2a — The Edge-Primacy Structure of Meaning]]
PROBE: In GMRTI's topological model, what is a "concept" (or node)?
[ ] An atomic Platonic entity that pre-exists all relations and gets linked later. --> GMRTI explicitly rejects substantialist concept-atoms (§2a.3).
[x] A post-hoc label for a region where relational edges have achieved sufficient density and stability. --> Correct: edges are primitive; nodes are emergent densities (§2a.4).
[ ] A fixed dictionary entry shared identically across speakers. --> Covenants are living topologies, not static dictionaries.

AUTHOR: Meaning resides in relational edges; concepts are localized stabilities in the edge-field (§2a.2, §2a.4).
DIVERGENCE: Treating labels as self-subsistent atoms hides structural divergence behind shared words.
```


**2a.5 — Edge Taxonomy** `[STABLE]`

Not all edges are alike. The GMRTI therefore introduces a working partition of
relation-types, because transmission failure often occurs specifically when one
party silently treats an edge of one type as though it were another — a failure
mode termed Edge-Type Misattribution (see 2c.3).

This taxonomy is itself a conceptual carving subject to the framework's own
metaagnostic commitments. The boundaries between types are contested — the line
between inferential and causal edges, for instance, is a live dispute in
philosophy of science — and the partition's completeness is not guaranteed. It
is offered as a diagnostic instrument, not a closed ontological inventory.
Future iterations may collapse, subdivide, or reorder these types as the
framework's operational experience accumulates.

The current working partition introduces a **lightweight tiered approach** to
manage the classification overhead:

**Tier 1: The Primary Coarse Cut (For Covenant Declaration)** Used upfront in
Stage 1 to establish basic orientation without excessive cognitive load
(aligning directly with the three CZP-bootstrapped primitives in §2e.5ii):
- **Inferential / Causal / Identity** — distinguishing logical consequence,
  worldly production, and semantic equivalence.
- **Other** — non-primitive relations deferred to Tier 2 unless flagged.

**Tier 2: The Finer Cut via JIT-OM (For Misattribution Repair)** Deployed
locally and retroactively only when an Edge-Type Misattribution is detected in
Stage 3:

- **Inferential edges** — what follows from what, and under which rules of
  consequence.
- **Causal edges** — what produces, enables, or constrains what in the world,
  independently of any reasoner's rules.
- **Procedural edges** — what sequence of operations constitutes a workable
  method for achieving an outcome.
- **Affective edges** — what is felt as linked, threatening, salient, or
  motivating; the emotional topology of a covenant.
- **Normative edges** — what ought to follow from what, and what counts as
  justification or obligation.
- **Identity edges** — what is treated as the same entity or concept for the
  purposes of reasoning or action.
- **Referential edges** — what expression points to what object, event, region,
  or other expression.
- **Excludes / Negation edges** — mutual exclusion, incompatibility, or
  inhibition between conceptual regions or edge-types (grounding §3g.4's
  declared mutual-exclusion checks).
- **Mereological / Taxonomic edges** — containment, part-whole (`part-of`), and
  subsumption (`is-a`) relations organizing hierarchical structure.
- **Structural edges** — organizational and scoping relations (such as context
  conditioning, quantifier scoping, and cross-cluster routing) that organize a
  covenant's topology without collapsing into any of the categories above.

All Tier 2 hyperedges optionally carry salience and confidence weights
$w_s, w_c \in [0, 1]$.

**Taxonomy Switching Rule**: The GMRTI operates under the Tier 1 coarse cut by
default during initial Covenant Declaration (note: `[->identity]` is a core
primitive bootstrapped by CZP in §2e.5ii, whose fine-grained disambiguation from
`Structural`, `Mereological`, and `Referential` edges is deferred to Tier 2
unless flagged). If a divergence is detected in Stage 2 and localized in Stage 3
as an Edge-Type Misattribution, the JIT-OM protocol triggers the activation of
the Tier 2 10-type taxonomy locally for that subgraph, transitioning the
classification from 'Other' or correcting the initial coarse cut to resolve the
mismatch.

```table
TITLE: Two-Tier Edge Taxonomy
| Tier | Operator | Primary Function | Activation |
|---|---|---|---|
| Tier 1 (Coarse) | Inferential / Causal / Identity | Logical consequence, worldly production, equivalence | Stage 1 (Covenant Declaration) |
| Tier 1 (Coarse) | Other | Deferred non-primitive links (proactively elevate `Normative`/`Affective` in High-DRC normative domains) | Stage 1 (Covenant Declaration) |
| Tier 2 (Refined) | Inferential / Causal / Identity | Logical consequence, worldly production, equivalence | Stage 3 (JIT-OM Repair) |
| Tier 2 (Refined) | Procedural / Normative / Affective | Method sequence, obligation, salience | Stage 3 (JIT-OM Repair) |
| Tier 2 (Refined) | Referential / Excludes | Designation, mutual exclusion | Stage 3 (JIT-OM Repair) |
| Tier 2 (Refined) | Mereological / Structural | Part-whole (`part-of`/`is-a`), scoping/routing | Stage 3 (JIT-OM Repair) |
```

**Operator Assignment Tests & Agreement (`[PROVISIONAL]`):** Each non-CZP Tier 2
operator is assigned by an operational test: `[->procedural]` if A encodes an
executable step producing state B; `[->normative]` if A asserts an obligation,
permission, or justification ("ought") over B; `[->affective]` if A attaches
motivational salience or valence to B; `[->referential]` if symbol A designates
entity B; `[->excludes]` if asserting both A and B under the same condition
yields contradiction; `[->mereological]` if A is a constituent part or subtype
of B (`part-of`/`is-a`); `[->structural]` if A sets scope, quantifier binding,
or organizational context for B. Because `[->normative]` and `[->affective]`
fold into `Other` at Tier 1 by default (creating post-hoc detection lag per
§5a.1vi and §5b.3), High-DRC normative domains must flag them upfront in Stage
1. Tier 2 annotations require inter-annotator agreement $\kappa \ge 0.70$ on
   calibration benchmarks before graduation from `[PROVISIONAL]`.


**2a.6** The illusion of understanding occurs when two covenants share a surface
    label — the same convenient handle — but have non-isomorphic edge-structures
    in the topological region that label points to. They are pointing at
    different parts of their respective fields with the same finger. `[STABLE]`

### 2b — Topological Depth Layers `[STABLE]`
`[PLAIN]` Some concepts are deeply buried — many steps away from anything you
can point at in the real world. The deeper a concept, the easier it is for two
people to think they share it when they actually don't.

Because concept-labels do not possess inherent substance, epistemic depth is
determined by topological dependency: how much of the rest of the network
depends on a given edge-cluster remaining stable.

- **Surface Subgraphs** — Edge-clusters that are highly context-dependent,
  easily renegotiated, and minimally load-bearing. Their alteration produces
  local disruption only. Transmission failures here are typically repairable
  through single-path clarification.
- **Structural Subgraphs** — Edge-clusters that route meaning between large
  regions of the semantic network. Revising these requires significant localized
  reconstruction and produces downstream effects on Surface Subgraphs that
  depend on them.
- **Axiomatic Edge-Clusters (Load-Bearing Regions)** — Edge-clusters that
  either (a) exhibit maximal structural centrality within the covenant (the rest
  of the covenant is organized around them, defined by structural
  inescapability rather than a distinct ontological type) or (b) encode an
  irreducible foundational commitment (§2b.2) whose revision the covenant
  rejects regardless of centrality. Their alteration requires rebuilding the
  covenant's identity. Crucially, they are rarely explicit — a covenant's
  axiomatic regions are usually invisible to its holder until extreme divergence
  pressure surfaces them.

**2b.1** The practical significance of depth is asymmetric: Surface failures are
    cheap to repair; Structural failures are costly; Axiomatic failures may be
    irreducible. A primary function of the GMRTI algorithm is to navigate
    efficiently from detected surface divergence inward to the layer where
    divergence actually originates. `[STABLE]`

**2b.2 — Detection via Dependency-Tracing Scan** `[PROVISIONAL]`

To locate Axiomatic Edge-Clusters without relying purely on subjective
introspection, the GMRTI prescribes two complementary checks:
1. **Dependency-Tracing Scan**: an algorithmic traversal calculating the
   downstream propagation impact of hypothetical edge revisions within the
   **connected core of the declared domain subgraph** (excluding unreferenced
   padding nodes so boundary expansion cannot artificially dilute centrality,
   subject to a minimum core size floor — default $|V_{\text{sub}}| \ge 8$
   domain nodes, recommended range $5\text{–}15$). Any declared edge-cluster
   whose alteration forces structural reconfiguration in more than a declared
   fraction of dependent nodes in that connected core (provisionally calibrated
   to a 30% node threshold, invariant under adding isolated peripheral nodes) is
   classified as *Axiomatically Active*. Because this scan operates strictly
   over *declared* edges, it cannot detect undeclared axiomatic clusters;
   undeclared axioms must be surfaced via probe-driven Path-Stripping Probing
   and PCP (§2f.5iv–v).
2. **Foundational-Commitment Test**: a qualitative/behavioral check asking
   whether the disputed premise encodes a logical, ontological, epistemological,
   or value commitment (§3f.1) whose revision is rejected regardless of
   centrality — catching peripheral irreducible value splits while preventing
   central but revisable lemmas from being misclassified as axiomatic. To
   prevent unfalsifiable self-declaration, the claiming party must supply at
   least one concrete **witness probe** (a counterfactual scenario showing where
   revising the premise flips a downstream action or value judgment).


### 2c — Divergence Taxonomy `[STABLE]`
`[PLAIN]` A map can go wrong in two main ways right now — a word can be a hollow
label with no working connections behind it, or it can have the wrong
connections — plus a third way when your notes go stale over time. Knowing which
kind of error you are dealing with tells you how to fix it.

**2c.1** The GMRTI identifies three primary divergence types:

- **2c.1i — Anchor-Only Subgraph** — The transmitting covenant attempts to
  reference an edge-cluster for which the receiving covenant holds a
  **domain-empty lexical handle**: a shared surface label carrying only generic
  lexical or syntactic associations with zero domain-operational edges attached
  to it. The receiver is not pointing at a void (which would violate §2a.2),
  nor at conflicting domain rules (Edge Divergence), but at a hollow lexical
  shell. This is the deepest and most dangerous divergence type, requiring
  Polyphonic Encoding to construct domain-operational topology behind the
  shared label.
- **2c.1ii — Edge Divergence** — Both covenants possess an edge-cluster
  associated with the same surface label, but the internal topology of those
  clusters conflicts. The covenants appear to share a concept but operate with
  it differently. This is the most common source of arguments that feel
  unresolvable while being, in principle, repairable.
- **2c.1iii — Temporal Drift Divergence** — Divergence arising not from covenant
  difference but from covenant change over time. The transmitting state of a
  covenant at *t₁* and the receiving state at *t₂* have drifted, producing
  mismatch between encoded and decoded edge-structure within what appears to be
  a single continuous covenant.
- **2c.1iv — The Empty Wrapper vs. Mismatched Currencies Allegory**
  `[ALLEGORY: DIVERGENCE-TYPES]`
  `Route: empty chocolate wrapper (Anchor-Only Subgraph) vs. USD vs. AUD
  ("dollar" Edge Divergence).`
  An *Anchor-Only Subgraph* is like an empty golden chocolate wrapper with no
  chocolate inside: a person can repeat the word "sovereignty", but has zero
  working operational connections attached to it. An
  *[[Divergence|Edge Divergence]]* is like two people both using the word
  "dollar", where one person means US Dollars and the other means Australian
  Dollars: both hold real value and real rules, but their expectations clash the
  instant they try to make a trade.


**2c.2** These three types are not always cleanly separable in practice; real
    transmission failures often involve combinations. The taxonomy's value is
    diagnostic, not exhaustive. `[PROVISIONAL]`

```table
TITLE: Divergence Taxonomy & Diagnostic Signatures
| Divergence Type | Receiver State | Required Repair |
|---|---|---|
| Anchor-Only Subgraph | Domain-empty lexical handle (zero domain-operational edges) | Generative Scaffolding + [[Polyphonic Encoding]] |
| Edge Divergence | Shared label with conflicting topology | Local Alignment + [[Boundary-Tracing Encapsulation]] |
| Edge-Type Misattribution | Shared A-to-B link with mismatched type | Explicit Type Declaration via [[Just-In-Time Ontological Marking (JIT-OM)\|JIT-OM]] |
| Temporal Drift Divergence | Covenant shift between t_1 and t_2 | Archival Reconstruction ([[Temporal Stranger]]) |
```

**2c.3 — Edge-Type Misattribution: A Subtype of Edge Divergence** `[STABLE]`

The introduction of the Edge Taxonomy (2a.5) reveals a subtype of Edge
Divergence that is easily under-diagnosed: **Edge-Type Misattribution**.

Edge-Type Misattribution occurs when both covenants possess the A-to-B relation
— neither party is missing the connection — but each assigns it to a different
edge-type. One party holds the connection as inferential (B follows from A by
logical consequence); the other holds it as causal (A produces B in the world).
One holds it as normative (A ought to lead to B); the other as procedural (A is
the method that produces B). The surface label is shared; the relation-type is
not.

This is diagnostically significant because it is invisible to standard
divergence detection. The parties each confirm that they connect A to B — so no
Anchor-Only Subgraph is flagged, and the apparent Edge Divergence may not
surface until downstream operational consequences reveal that each party was
reasoning from a structurally different kind of connection. An inferential edge
licenses deductive moves; a causal edge licenses predictive ones; a normative
edge licenses evaluative ones. Reasoning correctly from a misattributed
edge-type produces conclusions that appear internally valid but are
systematically incompatible with the other party's conclusions — and the source
of incompatibility is invisible without explicit edge-type declaration.

The repair strategy for Edge-Type Misattribution is therefore distinct from
standard Edge Divergence repair: rather than Local Alignment of topological
structure, it requires explicit declaration and negotiation of edge-type — which
is precisely the kind of JIT-OM operation the framework prescribes. Note the
Tier 1 detection ceiling: because Tier 1 lumps Normative and Procedural edges
into `Other`, misattribution between them surfaces only when downstream
operational probes diverge (§5b.3).

### 2d — Institutional Meta-Covenants: Federated Graphs `[PROVISIONAL]`
`[PLAIN]` A group or an organization doesn't have a single shared brain.
Instead, they share written rules, guidebooks, and definitions. To keep everyone
on the same page, those shared documents must be actively maintained and
updated.

**2d.1** Institutions and communities lack singular consciousness. They cannot
    hold a semantic covenant in the way an individual does. Their collective
    semantic structure is a *Federated Graph*: a distributed, externalized
    topology that no single constituent member holds in full.

**2d.2** Meaning is stabilized across a community via **Artifact Anchors** —
    written laws, canonical texts, standardized protocols. However, because
    artifacts are textual, they are themselves subject to Temporal Drift.
    Artifact Anchors can only function as immutable scaffolds when paired with
    an active **[[Maintenance Covenant]]** (a prescriptive interpretive body of
    designated domain custodians or automated consistency auditors, authorized
    to ratify §2d.4 Delta Graph repairs and replaceable via §7d.5 when drift
    exceeds threshold) whose explicit purpose is to continuously negotiate and
    counteract the artifact's drift using GMRTI principles. The anchor slows
    drift; the Maintenance Covenant manages the residual. `[PROVISIONAL]`

- **2d.2i — The Vault Kilogram and Measurement Scientists Allegory**
    `[ALLEGORY: ARTIFACT-ANCHORS]`
    `Route: platinum cylinder (Artifact Anchor) + calibration team (Maintenance
    Covenant) -> 2019 Planck-constant protocol upgrade.`
    Historically, international metrology anchored what a "kilogram" meant by
    keeping a polished cylinder of platinum-iridium in a sealed vault near Paris
    (the [[Artifact Anchor]]). Over decades, microscopic contamination and wear
    caused tiny mass drifts. Without a dedicated team of scientists regularly
    cleaning, checking, and re-calibrating secondary standards against it (the
    Maintenance Covenant running
    [[Periodic Re-Mirroring Protocol|Periodic Re-Mirroring]]), scales would
    slowly drift apart without anyone realizing it — until 2019, when metrology
    replaced the physical cylinder with a procedure-defined Planck-constant
    standard, illustrating how a Maintenance Covenant can upgrade a decaying
    physical anchor into an operational protocol.

**2d.3** The Federated Graph model has a critical implication: institutional
    transmission failures are not the same as individual transmission failures.
    An institution can transmit successfully even when no two members fully
    understand each other, provided Artifact Anchors are sufficiently robust.
    Conversely, an institution can fail to transmit even when all members
    believe they understand each other, if the Artifact Anchors have decayed
    faster than individual covenants have noticed. `[PROVISIONAL]`

**2d.4 — Countering Anchor Decay via Periodic Re-Mirroring Protocol**
`[PROVISIONAL]`

To combat Artifact Anchor decay before institutional failure occurs, the
Maintenance Covenant executes the **Periodic Re-Mirroring Protocol**: at
regularly scheduled epochs, the community's operating Federated Graph is audited
against the Artifact Anchor under the zero-charity Mirror posture (DRC → 1.0).
This produces a formal desynchronization *Delta Graph* that maps cumulative
semantic drift, triggering targeted maintenance repair before operational
coordination fractures.


### 2e — Rational Agnosticism as Operational Posture `[STABLE]`
`[PLAIN]` When testing how well you explained something, pretend you are a
robot: use only the exact words on the page, and add nothing from your own
memory or friendly guesses. If the meaning still gets through, your explanation
is off to a strong start — though important claims still need more than one
independent check.

**2e.1** The GMRTI requires that any receiver engaged in deliberate
    transmission-testing treat themselves as a *Rationally Agnostic* entity: one
    who possesses only the edge-structures explicitly declared in the current
    transmission session, and who makes no appeal to unstated contextual grease,
    shared cultural assumptions, or inferred authorial intent.

- **2e.1i — The Literal Robot Stress-Test Allegory**
    `[ALLEGORY: RATIONAL-AGNOSTICISM]`
    `Route: friend's eye-glance charity vs. literal robot halting on missing
    referents (The Mirror).`
    When a friend says *"Hand me that thing by the door"*, you guess correctly
    because you know your friend and notice their eyes glance at the umbrella.
    That is natural human charity. Rational Agnosticism (acting as
    [[The Mirror]]) is testing your sentence with a literal-minded robot that
    knows only the words actually spoken: the robot halts and asks *"Which
    object? What door?"* Deliberately refusing to fill in the blanks with
    instructions before sending them to a stranger.


**2e.2** This is an operational posture, not a metaphysical claim. Real
    receivers are never truly rationally agnostic — they always bring existing
    covenants to bear. Rational Agnosticism is a *discipline of deliberate
    suspension*, not a description of a possible epistemic state.

**2e.3** The value of this posture is diagnostic: by temporarily suspending the
    interpretive charity that makes real communication feel smooth, it surfaces
    the hidden load-bearing work that shared contextual grease is doing — work
    that will fail when that grease is absent (across cultures, across time,
    under adversarial conditions). `[STABLE]`

**2e.4** Complete context-elimination — assuming that a transmission is only
    robust if it survives reconstruction by a receiver who lacks all contextual
    grease — is a useful approximation, not an architectural principle. Complete
    context-elimination is not a purified transmission environment; it is a
    pathological one. The GMRTI's goal is to make dependency on shared context
    *explicit and navigable*, not to eliminate it. `[STABLE]`

**2e.5 — Minimal Intelligibility Bootstrap** `[STABLE]`

To address the pathological mirror failure where low charity prevents any signal
decoding, we introduce the **[[Minimal Intelligibility Bootstrap]] (MIB)**.
Rational Agnosticism does not assume absolute zero knowledge. Every receiver
presupposes a baseline decoding substrate. The MIB stratifies this substrate
into two layers:

- **2e.5i — The Minimal Substrate** (framework-independent): The weakest shared
  assumption required for *any* structured communication to begin. It requires
  only that both agents can: (a) distinguish signals from non-signals; (b)
  detect repetition and contrast across sequential signals; (c) distinguish
  their own internal states or conceptual regions from one another (internal
  individuability). This substrate carries no GMRTI-specific content and
  presupposes no shared salience criteria, analogical matching, edge-types, or
  relational grammar. `[STABLE]`

- **2e.5ii — The Primitive Covenant** (GMRTI-specific): The additional shared
  assumptions required for GMRTI-mediated communication specifically. This
  includes the three core primitive relational operators (`[->causal]`,
  `[->inferential]`, `[->identity]`) bootstrapped via CZP, the edge-primacy
  structural commitment (2a.2), and the Tier 1 coarse taxonomy
  (inferential/causal/identity/other). Of the remaining seven Tier 2-only
  operators, `[->procedural]`, `[->referential]`, `[->excludes]`,
  `[->mereological]`, and `[->structural]` are operationally introduced via
  interactive ostension or compositional templates (e.g., `A [->procedural] B`:
  "executing step A produces state B"; `A [->referential] B`: "symbol A
  designates entity B"; `A [->excludes] B`: "A and B cannot both hold under
  the same condition"; `A [->mereological] B`: "A is a constituent part of B";
  `A [->structural] B`: "A's identity depends on position in relation B"),
  whereas `[->normative]` and
  `[->affective]` cannot be reduced to non-normative or non-experiential
  primitives and are negotiated locally via JIT-OM (3 CZP primitives + 7
  additional operators = 10 Tier 2 operators in total). The Primitive Covenant
  is
  itself a semantic framework
  subject to transmission error — its establishment between agents is a
  transmission problem that the MIB does not solve but CZP and JIT-OM address.
  `[STABLE]`

- **2e.5iii — The Covenant Zero Protocol (CZP)**: The procedure for
  bootstrapping the GMRTI-specific Primitive Covenant from the Minimal
  Substrate. CZP operates via interactive ostensive reference and intervention
  games (establishing shared salience and relational similarity matching rather
  than presupposing them in the Minimal Substrate): (a) agents map causal
  relations via **intervention and counterfactual dependence** tests — verifying
  that manipulating $A$ alters $B$ while holding confounders fixed, rather than
  bare temporal co-occurrence (defining `[->causal]`); (b) agents map
  inferential relations via **truth-preserving entailment** checks across
  substitutions, rather than bare pattern co-occurrence (defining
  `[->inferential]`); (c) agents map identity by establishing biconditional
  signal substitution across probes (defining `[->identity]`). For text-only or
  LLM Mirrors where physical ostension is unavailable, CZP is replaced by
  explicit **Compositional Operator Calibration Examples** embedded inside the
  frozen Mirror Profile $\Pi$ (§3a.4): e.g., `[->causal]` ("raising gain
  $\lambda \to 1$ shifts $A_{t+1}$ toward $D_t$; reversing $\lambda \to 0$
  does not"), `[->inferential]` ("if $x > 0$ then $x^2 > 0$, preserving truth
  under $x = 2$"), and `[->identity]` ("$H_{\max}(S \mid \Pi)$ and
  $\log_2 |\{[G_R]\}|$ substitute identically across all $\Pi$-probes").
  `[PROVISIONAL]` for text-only CZP. Once these core primitives are
  established, the coarse taxonomy is active and Tier 2 operators can be
  deployed as needed.

Calibrating the DRC to maximum (1.0) reduces interpretive charity to the Minimal
Substrate baseline. Because the Minimal Substrate itself supplies no natural-
language lexicon or syntax, Audit Mode (§3a.4) binds natural-language evaluation
to an explicit, frozen **Mirror Profile** inside $\Pi$ (declaring permitted base
vocabulary/grammar, excluded domain knowledge, tool access, sampling parameters,
and session isolation) so lexical competence is bounded and reproducible rather
than smuggled in unstated. GMRTI-mediated repair additionally requires the
Primitive Covenant, whose sharing between agents is a precondition acknowledged
as non-trivial, not a background assumption that can be silently presupposed.

```diagram LR
TITLE: Stratified Minimal Intelligibility Bootstrap (MIB)
SUB["Minimal Substrate — Signal detection & individuation"]
CZP("Covenant Zero Protocol — Ostensive association games")
PRIM["Primitive Covenant — causal, inferential, identity"]
JIT("Tier 2 JIT-OM — procedural, normative, affective, referential, excludes, mereological, structural")
SUB -->|bootstraps| CZP
CZP -->|establishes| PRIM
PRIM -->|composes or negotiates| JIT
```



### 2f — Polyphonic Encoding `[STABLE]`
`[PLAIN]` When something is really important, give more than one way to reach
the idea — like offering a definition, a picture, and a real-world example. If
one route is blocked, the others still carry the meaning.

**2f.1** *Polyphonic Encoding* is the deliberate provision of multiple
    structurally independent edge-paths to the same semantic destination within
    a single transmission act. It is the GMRTI's primary proactive transmission
    fidelity strategy.

**2f.2** Redundancy in transmission — the everyday name for Polyphonic Encoding
    — is not a stylistic failure or a sign of imprecision. It is an
    epistemically necessary response to the metaagnostic condition: since no
    single edge-path can be guaranteed to survive reconstruction within an
    unknown receiving covenant, encoding the same semantic destination via
    multiple independent routes increases the probability that at least one path
    arrives intact. `[STABLE]`

**2f.3** Polyphonic Encoding is structurally present in virtually every domain
    of effective communication, often without explicit recognition: `[STABLE]`

- **2f.3i** *Internet packet protocols*: multipath redundancy and forward-error-
    correction protocols route duplicate or coded payloads across multiple
    physical paths simultaneously (while standard IP routing recovers
    dynamically by rerouting around failed links); if one path fails, another
    carries the payload to its destination.
- **2f.3ii** *Pedagogy*: a teacher states the definition, provides a concrete
    example (`[ALLEGORY]`), offers an analogy, then asks a question that forces
    the student to produce the concept themselves. Each is a structurally
    independent route to the same conceptual destination.
- **2f.3iii** *Legal drafting*: a law defines a term, then provides an
    exhaustive list of cases it covers, then specifies cases it explicitly
    excludes — three independent routes to the same operational boundary.
- **2f.3iv** *This document*: key concepts are stated abstractly in Appendix G
    (Glossary), instantiated concretely via allegories where applicable (e.g.,
    §1a.5i, §1a.5ii, §7d.4), and contextualized within examples. Each
    independent formal or allegorical instantiation (`[ALLEGORY]`, formal
    definition, worked example) serves as a distinct route to the same
    destination (whereas `[PLAIN]` blocks serve as lossy accessibility entry
    ramps rather than destination-isomorphic routes).

**2f.4** The relationship between Polyphonic Encoding and transmission depth
    layers is asymmetric and critical: `[STABLE]`

- **2f.4i** Surface Subgraph transmission failures are typically repairable with
    single-path clarification; Polyphonic Encoding is useful but not mandatory
    here.
- **2f.4ii** Structural Subgraph transmission failures benefit significantly
    from Polyphonic Encoding, as multiple routes reduce the probability of total
    reconstruction failure.
- **2f.4iii** **Axiomatic Edge-Cluster transmission requires mandatory
    Polyphonic Encoding — proactively for all recognized/declared Axiomatic
    claims in Stage 1, and retroactively upon any newly surfaced Axiomatic
    cluster in Stage 3.** Because hidden axiomatic claims are often invisible to
    their holder until divergence pressure surfaces them (§2b), the mandate
    binds upfront wherever an axiom is declared and triggers immediately
    whenever Stage 3 reveals an undeclared axiom. `[STABLE]`

**2f.5 — Redundancy-Masking: The Failure Mode of Polyphonic Encoding**
`[STABLE]`

**2f.5i** Polyphonic Encoding is not purely beneficial. Its critical failure
    mode is *Redundancy-Masking*: the phenomenon in which successful multi-path
    transmission conceals a local topological void that would produce failure
    under single-path conditions.

**2f.5ii** When an Anchor-Only Subgraph exists in a receiving covenant, a
    sufficiently rich Polyphonic Encoding may route around it entirely —
    arriving at the correct semantic destination via intact paths while leaving
    the void undetected. The transmission feels successful. The comosí holds.
    But the deficit remains, and when conditions change such that the redundant
    paths are unavailable (different context, different interlocutor, different
    domain), the void will produce catastrophic failure precisely when it is
    least expected.

**2f.5iii** Redundancy-Masking is therefore a source of *false comosí* —
    apparent semantic sufficiency sustained by backup routes that will not
    always be present (demonstrated allegorically by the shift from the domestic
    living room to the contemporary art gallery in §1a.5ii). The GMRTI must
    account for this: Polyphonic Encoding should be paired with explicit
    divergence-checking to ensure that successful transmission has not merely
    routed around a void rather than filled it. `[STABLE]`


**2f.5iv — The Detection of Redundancy-Masking via Path-Stripping Probing**
`[STABLE]`

To resolve the threat of a false comosí sustained by redundancy-masking, the
GMRTI introduces the **Path-Stripping Probing** protocol. Because a stateful
receiver who has already absorbed multiple paths cannot cognitively "un-read" a
backup path, PSP is stratified into two operational regimes:
- **Split-Cohort / Fresh-Session PSP** (true isolation): Independent naive
  receivers or stateless agent sessions receive only a single path $p_i$ with
  $p_{\neq i}$ stripped.
- **Single-Cue Reconstruction** (stateful heuristic for $N=1$ Self-Annotation
  or $N=2$ dialogue): The receiver reconstructs the target from a single
  isolated cue while explicitly logging prior-path bleed, treated as a weaker
  diagnostic signal than split-cohort isolation.

If reconstruction under the isolated path fails or drops below the Operational
Action Threshold (§3c.3), a hidden void is localized. Under **Split-Cohort /
Fresh-Session PSP**, this transforms redundancy-masking from an unobservable
limit into a testable boundary (`[STABLE]` for deterministic receivers;
`[PROVISIONAL]` for **stochastic receivers** such as fresh LLM sessions). For
stochastic receivers, a path passes under a **one-sided exact binomial test**
against a DRC-coupled null $H_0: p \le p_{\min}(\text{DRC})$ tied to the
Operational Action Threshold (§3c.3) at per-path level
$\alpha_{\text{path}} = \alpha_{\text{claim}} / m_{\text{paths}}$ (Bonferroni
family-wise control across the $m_{\text{paths}} \le 3$ tested paths of a
claim):
- *Minimal non-chance baseline* ($p_{\min} = 0.50$, advisory floor only):
  $5/5$ passes ($K = 5$, $\alpha = 0.05$, exact null $p = 0.031$) or $\ge 7/8$
  passes ($K = 8$, $\alpha = 0.05$, exact null $p = 0.035$, reducing
  false-rejection risk at $p = 0.90$ from $\approx 41\%$ to $\approx 19\%$).
  Because $H_0: p \le 0.50$ only certifies reliability slightly above chance,
  it is insufficient for High-DRC claims.
- *DRC-coupled action thresholds* (`[PROVISIONAL]`): Refinement Mode
  ($p_{\min} = 0.75$) requires e.g. $11/11$ passes ($\alpha = 0.05$,
  $0.75^{11} = 0.042$); High-DRC Audit Mode ($p_{\min} = 0.90$, approaching
  §3c.3 low-variance execution) requires e.g. $29/29$ passes ($\alpha = 0.05$,
  $0.90^{29} = 0.047$) or an equivalent multi-session bounded-failure binomial
  gate. Under **$N=1$ Single-Cue Reconstruction**, prior-path bleed introduces
  an unquantified false-negative rate and the result is advisory only `[OPEN]`.

**Polyphonic Node Detection**: PSP produces false positives on legitimately
polysemous/disjunctive hub nodes — nodes where a single lexical label routes
structurally independent, context-conditional meanings. To break the diagnostic
circularity without prematurely requiring Tier 2 edge-typing, the GMRTI defines
a two-tiered disambiguation pre-check restricted to **content-bearing domain
edges** — operationally defined as edges carrying a declared §2a.5 type or
domain-relation label (excluding bare syntactic/lexical co-occurrence), bounded
to the top-20% highest-degree domain nodes in Refinement Mode and 100% of domain
nodes in Audit Mode:
- **Tier 1 Structural Pre-screen**: In the default state, any node in the
  sampled set with domain in-degree ≥ 2 and out-degree ≥ 2 (regardless of
  edge-types) is flagged for a **Disambiguation Pre-Check**: test whether the
  incoming paths license the *same* downstream inferences across declared probes
  (convergent polyphonic node) or *context-disjoint* inferences (candidate
  disjunctive/polysemous hub).
- **Tier 2 Refined Pre-screen**: Where Tier 2 JIT-OM is already active,
  flagging requires two or more incoming domain edges of distinct types and two
  or more outgoing domain edges of distinct types, followed by the same
  inference-disjointness check.

Classifying a node as a disjunctive/polysemous hub is auditable and requires the
**party invoking hub classification** (or the author/auditor in Self-Annotation)
to supply **explicit context-disjointness witness probes** demonstrating
distinct downstream behaviors across contexts (preventing arbitrary hub
reclassification to evade single-path testing). PSP applied to confirmed
disjunctive/polysemous hub nodes uses a strengthened threshold: *all* paths must
fail before a void is declared, rather than any single path. On convergent
polyphonically encoded nodes (destination-isomorphic paths to a single meaning
per §2f.6), PSP tests each path $p_i$ in isolation with paths $p_{\neq i}$
stripped: if any single path $p_i$ drops below the Operational Action Threshold
(§3c.3) when the others are stripped, a local topological void on $p_i$ is
confirmed.

```diagram
TITLE: Path-Stripping Probing & Disjunctive Hub Pre-Screen
NODE{"Flagged Node — in-degree >= 2 and out-degree >= 2"}
CHECK{"Inference Check — Same inferences across probes?"}
CONV["Convergent Polyphonic Node — Test each path p_i in isolation"]
HUB["Disjunctive / Polysemous Hub — Void only if ALL paths fail"]
NODE --> CHECK
CHECK -->|Yes| CONV
CHECK -->|No| HUB
```

```mirror probe
TITLE: Redundancy-Masking & Path-Stripping
TARGET: [[2f — Polyphonic Encoding]]
PROBE: Why does GMRTI pair Polyphonic Encoding with Path-Stripping Probing?
[ ] To delete redundant paths and shorten the document. --> Compression without proof is covenant intrusion (§6b.4).
[ ] To prove that all paths use identical intermediate nodes. --> Polyphonic paths must be route-independent (§2f.6).
[x] To detect local topological voids (Anchor-Only Subgraphs) that backup paths might be routing around. --> Correct: Path-Stripping exposes false comosí masked by redundancy (§2f.5).

AUTHOR: Backup paths can route around a local void, creating false comosí; stripping paths one by one surfaces the hidden deficit.
DIVERGENCE: Assuming multi-path success proves single-path health leaves the transmission fragile under context shift.
```

**2f.5v — The Latent Comosí Ceiling Resolution** `[STABLE]`

- **[[Null-Effect Equivalence Axiom]]**: If a latent topological divergence
  between
  two covenants has no behavioral consequence across all declared boundary
  conditions of the active domain, it is treated as operationally null under
  comosí (§3c.3). This null-effect status is
  strictly provisional and is invalidated whenever boundary conditions expand;
  it carries zero operational risk only within the currently declared domain.
- **[[Proactive Chaotic Probing (PCP)]]**: To detect latent divergences that
  *would*
  produce future failures, the GMRTI defines the PCP protocol. PCP proactively
  runs Path-Stripping Probing on random samples of polyphonically encoded
  nodes and candidate disjunctive hubs
  during scheduled maintenance intervals or dedicated audit states (high DRC),
  simulating path failure to force latent differences to surface before they
  trigger real-time faults.

- **2f.5vi — The Four-Engine Airplane Ground Test Allegory**
  `[ALLEGORY: PATH-STRIPPING]`
  `Route: 4-engine flight masking broken fuel pipe (Redundancy-Masking) -> solo
  engine ground test (Path-Stripping Probing).`
  A four-engine airplane can fly smoothly even if Engine #3 has a broken fuel
  pipe, because the other three engines supply enough thrust to hide the problem
  during cruising flight
  ([[Redundancy-Masking]]).
  [[Path-Stripping Probing]] is the ground
  stress test where mechanics shut off all other engines so each engine is
  tested by itself. When Engine #3 is tested all by itself, it immediately
  sputters and stalls, revealing the broken pipe before the plane takes off into
  a storm.

**2f.6 — Core Path Minimization** `[STABLE]`

To prevent polyphonic complexity from expanding the graph's surface area and
introducing semantic drift, the GMRTI mandates **Core Path Minimization**:
redundant encoding paths must maintain *destination-isomorphism* — terminating
at the identical semantic destination and licensing the same downstream
operational inferences — while preserving *route-independence* across disjoint
intermediate topological structures. Redundant paths must refrain from
introducing extraneous unanchored concepts or unrelated semantic domains beyond
what is strictly necessary to construct the alternative route.



### 2g — Syntactic Edge-Forcing `[PROVISIONAL]`
`[PLAIN]` If you force yourself to name the exact *kind* of relationship between
two ideas (like "A causes B" versus "A is just another word for B"), you avoid
misunderstandings before they can even start.

**2g.1** Polyphonic Encoding and JIT-OM address semantic entropy by respectively
    multiplying paths and marking ontological types at sites of detected
    failure. Both operate *around* the surface expression: one adds routes, the
    other adds labels. A third mechanism operates *within* the surface
    expression itself: Syntactic Edge-Forcing. `[STABLE]`

**2g.2** Syntactic Edge-Forcing occurs when the grammatical or compositional
    structure of an expression requires the receiver to traverse a specific
    relational path through semantic space as a constitutive condition of
    decoding the expression. The edge traversal is not optional — it is
    load-bearing in the very act of comprehension. `[STABLE]`

**2g.3** The clearest natural examples appear in oligosynthetic and
    root-compounding formal languages. When a concept is built transparently
    from
    compositional roots — rather than assigned an opaque or lexicalized label —
    the receiver cannot decode the compound without activating the relational
    edge between its components (though lexicalized compounds in natural
    language often drift into opaque labels, losing this forcing property). The
    grammar forces a specific traversal of the semantic network. This is
    structurally different from a non-compositional word, which assigns an
    arbitrary label to a concept without encoding the relational path by which
    the concept was reached. `[STABLE]`

**2g.4 — The Concatenation Insight & Edge-Annotation Prototype** `[PROVISIONAL]`

In a compositional expression of the form `A + B`, the `+` operator is not
merely additive labeling: it declares that a structural relation exists between
A and B, though it leaves *which* relation underspecified. The receiver, in
order to decode `A + B`, must traverse a relational edge between A and B.

We prescribe a formal set of ten canonical relational operators (the 3 CZP
primitives plus `[->other]` = 4 operators at Tier 1, expanding to 10 canonical
operators at Tier 2 — excluding `[->other]` — each optionally carrying salience
and confidence weights $w_s, w_c \in [0, 1]$):
- `[->inferential]` (logical consequence)
- `[->causal]` (physical/worldly production)
- `[->procedural]` (methodological sequence)
- `[->normative]` (justification/obligation)
- `[->identity]` (semantic equivalence)
- `[->referential]` (object designation)
- `[->affective]` (salience/motivation)
- `[->excludes]` (negation / mutual exclusion / inhibition)
- `[->mereological]` (containment: `part-of` / `is-a`)
- `[->structural]` (organizational / scoping / context-conditioning link)

A compositional expression that specifies not only *that* A connects to B but
*what kind* of connection it is — e.g., `A [->causal] B` versus `A
[->inferential] B` — achieves a stronger entropy reduction by preemptively
preventing Edge-Type Misattribution (2c.3). As an **Edge-Annotation**
operational prototype (distinguished from true grammatical forcing, since
bracketed tags remain removable labels in English prose), we annotate key stable
claims in this treatise with Tier 2 operators as exemplars (see 2g.7).

- **2g.4i — The Jigsaw Puzzle Joint Allegory** `[ALLEGORY: EDGE-FORCING]`
  `Route: flat square blocks (untyped link) vs. tongue-and-groove joint
  (Edge-Forcing) -> single alignment.`
  If you lay two flat, square wooden blocks side-by-side, someone could stack
  them, push them apart, or glue them backwards.
  [[Syntactic Edge-Forcing]] is cutting a specific tongue-and-groove puzzle
  joint into the wood: the blocks can only slide together in one exact
  alignment. The shape of the joint itself forces the connection, preventing
  [[Edge-Type Misattribution]].

**2g.5 — The [[Apodictic Comosí]]: Mathematical Language as Model** `[STABLE]`

The strongest known instance of Syntactic Edge-Forcing is mathematical notation.
The epsilon-delta definition of a limit does not merely label a concept — it
forces the reader to activate specific relational edges: universal
quantification scoping over existential quantification, implication
directionality, the metric structure of absolute value. One cannot read the
expression without traversing these edges; they are constitutive of the
expression's decodability.

The result is what the GMRTI terms an *apodictic comosí*: a functional overlap
between covenants so tightly constrained by syntactic structure that —
**conditional on grounded primitive training** (§2g.6i) — the residual semantic
entropy, while not literally zero, is negligible *relative to natural language*
within the domain defined by that shared training. Syntax enforces
symbol-to-symbol structural discipline, whereas semantic grounding is supplied
by the community's ostensive and operational training (preventing purely
syntactic rule-following without operational grasp). (Residual entropy is never
zero absolutely: convention disputes — open vs. closed intervals,
ring-with-unity vs. ring-without — show that even formal notation retains
residual entropy.) Within a grounded community, the definition of a limit can be
stated in a single formal sentence and received with near-univocal fidelity
without iterative repair, Polyphonic Encoding, or JIT-OM.

**2g.6 — Scope and Limits of Syntactic Edge-Forcing** `[STABLE]`

Syntactic Edge-Forcing is not universally applicable. Its effectiveness is
bounded by two structural conditions:

- **2g.6i** *Shared primitive vocabulary*: Edge-forcing through composition only
    reduces entropy if the primitive components are themselves shared between
    covenants. If the primitives are themselves high-entropy — if their own
    edge-structures diverge significantly between covenants — compositional
    forcing propagates and amplifies rather than reduces entropy. This is
    precisely why mathematical edge-forcing works within communities sharing
    mathematical training and fails across communities that do not.
- **2g.6ii** *Concept-type limitations*: Syntactic Edge-Forcing is most powerful
    for concepts whose primary relational structure is logical or structural. It
    is weakest for qualia, normative concepts, and social constructs, where the
    most consequential edges are not logical dependencies but experiential
    associations or axiomatic commitments that no surface syntax can compel.
    Forcing the edge between "pain" and "undesirability" syntactically does not
    transmit the phenomenological content of pain; it only forces the logical
    label.

**2g.7** The GMRTI's prescription: Syntactic Edge-Forcing should be deployed
    where concept-type and shared primitive vocabulary permit it, as a
    complement to Polyphonic Encoding and JIT-OM — not as a replacement for
    either. Its deployment should be calibrated to the concept-type taxonomy of
    Section 5a. As Tier 2 **Edge-Annotation** exemplars (distinct from Stage 1
    Tier 1 coarse declarations), key stable claims in this treatise are
    annotated in situ:
- **§1a.1 (In Situ):** `Every idea [->identity] is a working configuration of
  relational edges [->mereological] within a semantic covenant.`
- **§1a.2 (In Situ):** `Distinct experiential histories [->causal] produce
  non-identical semantic covenants...`
- **§1a.3 (In Situ):** `Transmission of an idea... [->inferential] requires
  *reconstruction* (signal decoding [->procedural] edge mapping)...`
- **§2a.2 (In Situ):** `Meaning [->mereological] resides in relational edges,
  where an edge-cluster of sufficient density [->identity] constitutes the
  concept...`


### 2h — Boundary-Tracing Encapsulation `[STABLE]`
`[PLAIN]` In an interconnected web of ideas, fixing one broken piece can
accidentally shake other parts of the map. Encapsulation means drawing a clear
boundary around your fix so the ripples don't spread.

**2h.1** Under semantic holism, modifying an edge during localized repair
    propagates changes throughout the entire network, threatening the stability
    of unrelated concepts. To *attenuate* this propagation, the GMRTI introduces
    **Boundary-Tracing Encapsulation**.

**2h.2** Localized repairs must be enclosed in a boundary-covenant wrapper that
    is **opaque to live edit propagation but transparent to audit scans**. For
    live repair propagation, the wrapper treats the modified subgraph as a
    black-box node with a strictly declared interface (input/output edges),
    confining direct meaning-shifts to the encapsulated region. For diagnostic
    audits — specifically Dependency-Tracing Scans (§2b.2) and Path-Stripping
    Probing (§2f.5iv) — the wrapper is expanded (or weighted by its internal
    node cardinality) so encapsulation neither distorts the 30% dependent-node
    ratio nor shields internal voids from inspection.

- **2h.2i — The Submarine Watertight Bulkhead Allegory**
    `[ALLEGORY: ENCAPSULATION]`
    `Route: burst compartment pipe -> locked bulkhead doors (BTE wrapper) +
    controlled cables (typed interfaces).`
    If a pipe bursts in one compartment of a submarine, the crew does not let
    seawater flood the entire vessel. They immediately lock shut the heavy
    watertight doors on that specific room (the
    [[Boundary-Tracing Encapsulation]]
    wrapper). They repair the broken valve inside the sealed room, ensuring only
    safe, controlled cables pass through the bulkhead to the rest of the ship.

```table
TITLE: Functorial Mapping F: Submarine Bulkhead -> BTE (§2h.2i)
| Allegorical Object / Relation | Target BTE Object / Relation |
|---|---|
| Burst pipe in Compartment K | Localized Edge Divergence in subgraph S_K |
| Locking watertight bulkhead doors | Boundary-Tracing Encapsulation wrapper around S_K |
| Sealed room boundary | No un-declared edges cross S_K boundary |
| Controlled cables passing bulkhead | Strictly typed interface edges (input/output) |
| Preventing ship-wide flooding | Attenuating holistic meaning-shift propagation |
```


**2h.3** BTE provides *practical* isolation, not *theoretical* isolation. Under
    edge-primacy (2a.2), the meaning of interface edges is itself a function of
    the surrounding graph. Changes outside the boundary that alter the
    interpretive context of interface edges can therefore propagate *indirectly*
    into the wrapped subgraph. BTE's guarantee is that no *new edges* cross the
    boundary except through declared interfaces — it does not guarantee that the
    *meaning* of those interfaces is immune to external context change. This
    residual holistic leakage is a known structural limitation, bounded in
    practice for Surface and Structural repairs by keeping interface edge sets
    small and explicitly typed. For **Axiomatic repairs** (where dependent-node
    impact exceeds 30% per §2b.2), small-interface isolation is unavailable; BTE
    instead serves strictly as an explicit **interface quarantine and staged
    cutover boundary**, enumerating all affected downstream edges for
    coordinated migration rather than silent leakage. `[STABLE]`

```mirror clarification
TITLE: Limits of Syntactic Edge-Forcing
TARGET: [[2g — Syntactic Edge-Forcing]]
Q: If Syntactic Edge-Forcing achieves near-univocal fidelity in mathematics, why not use it everywhere?
A: Edge-forcing only reduces entropy when primitive components are already shared (§2g.6i) and works best for logical/structural relations. For qualia, normative commitments, and social constructs (§2g.6ii), syntax can compel a label but cannot transmit experiential or axiomatic content — so Polyphonic Encoding and JIT-OM remain essential.
```
