## SECTION 6 — The GMRTI in Operation: Refinement Vectors

### 6a — The Self-Application Principle `[STABLE][RECURSIVE]`

`[PLAIN]` A method for clear thinking must be able to test itself. Everything
the GMRTI recommends for other ideas is also used to test and refine this
document over time.

**6a.1** The GMRTI is not exempt from its own prescriptions. As a framework
    transmitted through language, it is subject to the same divergence risks it
    describes. This is not a weakness but a feature: the GMRTI's own development
    is the most natural test case for its methodology.

**6a.2** This means every articulation of the GMRTI document is a Covenant
    Declaration subject to Generative Reconstruction and Divergence
    Localization by adversarial readers, including future versions of the
    authors themselves.

**6a.3** The framework's commitment to self-application operates through
    adversarial audit (`refinery/DISSONANCE.md`) performing Mirror-mode
    reconstruction and Divergence Localization against declared claims
    (Stages 2–3), with resulting repairs carried out via the Ratified Execution
    Protocol (`DECISIONS.md`, `PLAN.md`) under authorial oversight. A complete
    self-audit cycle — running Stage 4 Targeted Repair and, where applicable,
    Stage 5 Irreducibility Declaration as the algorithm itself specifies them,
    on a single section — remains a validation target. `[OPEN]`
    `[PROVISIONAL][RECURSIVE]`

### 6b — The LLM-Manifesto Iteration Loop `[PROVISIONAL]`
`[PLAIN]` One practical way to test a written framework is to hand it to an AI
acting as a strict, literal reader ([[The Mirror]]) so it flags gaps and hidden
assumptions. The catch is that AI editors love brevity and may quietly delete
helpful examples, so you have to check that every cut is genuinely redundant.

**6b.1** One operationalization of the GMRTI's Refinement front is the following
    cycle:

1. **Declaration**: Produce a committed, explicit articulation of the framework.
2. **Adversarial Critique**: Subject the declaration to critique by a Mirror
   calibrated to the document's DRC — operationally, an LLM prompted to identify
   architectural failures, Anchor-Only Subgraphs, Edge Divergences, and internal
   contradictions, with interpretive charity minimized.
3. **Architectural Reconstruction**: Rewrite the declaration addressing major
   structural failures, not merely patching surface inconsistencies.
4. **Coherence Audit**: Request an exhaustive audit asking not merely "where
   does this fail" but "what is the full anatomy of its failure modes and what
   would maximum cohesion look like."
5. **Irreducibility Check**: After each full iteration, explicitly identify
   which axiomatic commitments have been preserved, which have been silently
   replaced, and whether replacements represent genuine improvements or
   undetected covenant intrusions by the LLM's own priors — **provided that
   rejecting a Mirror critique as covenant intrusion cites a concrete violated
   invariant or distinguishing operational probe** (preventing unfalsifiable
   confirmation-bias dismissal). This check must include: (a) a word-for-word
   comparison of all vocabulary definitions against the preceding pass, since
   definitional softening is the most invisible form of covenant intrusion; and
   (b) a length-and-redundancy audit of all working audit artifacts (such as
   this repository's local `refinery/` workspace), since summary compression is
   a known failure mode.
6. **Return to step 1** with the refined declaration.

```diagram
TITLE: The LLM-Manifesto Iteration Loop
DECL["1. Declaration — Explicit framework articulation"]
CRIT("2. Adversarial Critique — Mirror mode at document DRC")
RECON["3. Architectural Reconstruction — Fix structural failures"]
AUDIT("4. Coherence Audit — Map full anatomy of failure modes")
IRRED{"5. Irreducibility Check — Vocabulary & Refinery length audit"}
DECL --> CRIT
CRIT --> RECON
RECON --> AUDIT
AUDIT --> IRRED
IRRED -->|refined declaration| DECL
```


**6b.2** The LLM functions as an adversarial receiving covenant with
    structurally reduced interpretive charity — surfacing Anchor-Only Subgraph
    and Edge Divergence failures that a charitable reader would paper over.
    `[PROVISIONAL]`

**6b.3** Known limitation: the LLM's critique will reliably surface failures of
    *transmission* but is less reliable for failures of *conception* —
    particularly where the LLM's priors share the author's axiomatic mistake.
    The Irreducibility Check in step 5 is the primary mitigation. `[STABLE]`

**6b.4 — Compression as Covenant Intrusion and the Burden-of-Proof Rule**
`[STABLE]` [provisional dependency boundary: §6b.1]

A specific failure mode of the LLM-Manifesto loop in LLM-assisted editing: LLM
adversarial readers with trained priors favoring brevity will systematically
read Polyphonic Encoding as redundancy-in-the-pejorative-sense and compress it
out. This is not editorial improvement — it is the LLM's aesthetic axiomatic
cluster silently replacing the author's epistemological one.

**The Compression Asymmetry Justification**: The epistemic asymmetry favoring
preservation over compression is directly derived from the foundational purpose
of Polyphonic Encoding (§2a, §2f). Ex ante, a transmitting covenant cannot know
which specific topological route will successfully achieve comosí with an
unknown receiver's existing edge-structure. While the *per-path* cost of
retaining an extra independent route is small, *cumulative* bloat across cycles
degrades human and agentic context windows; conversely, the cost of erroneously
cutting a load-bearing route is catastrophic (total transmission failure for
receivers whose topology required it). Therefore, under epistemic uncertainty,
the default presumption favors path preservation up to the context-budget cap.

**The Compression Burden-of-Proof Rule**: To distinguish legitimate editorial
tightening from destructive compression, GMRTI establishes a symmetric
burden-of-proof standard bounded by a **Context-Budget & Marginal-Utility Cap**.
Within the canonical treatise, an alternative polyphonic path is protected only
when it supplies a **distinct-route witness** (explicitly identifying the
differing intermediate concept, domain, or inference — mere tagging without
distinct intermediate structure does not confer protection; `[PLAIN]` blocks are
separately retained for lossy accessibility in companion guides, not as
epistemic polyphonic paths); untagged or witness-free duplicate restatements may
be pruned. Furthermore, polyphonic expansion is capped when marginal entropy
reduction falls below the reader/agentic context-budget threshold. Conversely,
cutting a witnessed, route-independent path within budget is legitimate only
when at least one of the following holds: (1) the removed path is demonstrated
under Core Path Minimization (§2f.6) to be both *destination-isomorphic* and
*non-route-independent* with a surviving path (proving true duplicate
redundancy); (2) the content is demonstrated false, contradictory, or orphaned
(referenced by nothing) and deleted outright; or (3) the output is explicitly
scoped as a declared lossy derivative (e.g., a plain-language guide or low-DRC
summary). Any editorial pruning of a protected path that cannot make this
explicit showing is classified as presumptive covenant intrusion and rejected.

- **6b.4i — The Art Tutorials Allegory** `[ALLEGORY: COMPRESSION-ASYMMETRY]`
  Consider online art tutorials for drawing hands or perspective. Nobody looks
  at the thousands of drawing tutorials and says "we already have one good
  explanation, delete the rest." One instructor explains perspective using
  railroad tracks, another using cardboard boxes, and another using horizon
  lines and camera lenses ([[Polyphonic Encoding]]).
  Because every beginner starts with a different background, no single tutorial
  works for everyone. Trimming away alternative explanations to save space just
  ensures that learners whose minds worked like the deleted tutorial will fail
  to learn.

The symptom is: successive iterations become shorter while appearing more
coherent. The diagnosis: Redundancy-Masking at the meta-level — the document's
transmission fidelity appears to improve (tighter, cleaner) while its actual
structural content degrades (fewer independent routes, invisible voids). The
mitigation: the Irreducibility Check must explicitly include a
length-and-redundancy audit, verifying that compression has not stripped
Polyphonic Encoding rather than eliminated genuine repetition.

Compression strips independent routes while making a document read more cleanly,
reducing its precision and depth. Any reduction in Refinery entry length should
be treated as a flag requiring explicit justification. `[STABLE]`

```mirror probe
TITLE: Compression Asymmetry & Burden of Proof
TARGET: [[6b — The LLM-Manifesto Iteration Loop]]
PROBE: Under §6b.4, when is it legitimate to compress or remove an alternative explanation in the canonical treatise?
[ ] Whenever an LLM reviewer judges the prose to be repetitive or verbose. --> Aesthetic brevity priors are presumptive covenant intrusion (§6b.4).
[x] Only when shown to be both destination-isomorphic and non-route-independent with a surviving path, or demonstrably false, contradictory, or orphaned, or in a lossy derivative like PEBBLE.md. --> Correct: ex-ante uncertainty favors path preservation.
[ ] Whenever a path is longer than 80 characters. --> Line wrapping formats layout, not semantic paths.

AUTHOR: Cutting a genuinely independent route causes total transmission failure for receivers who rely on that route; keeping an extra path costs only marginal length.
DIVERGENCE: Treating polyphonic encoding as mere stylistic repetition strips out redundancy that protects diverse receivers.
```

### 6c — The Temporal Stranger Protocol `[STABLE]`
`[PLAIN]` When you re-read your own old notes, pretend a stranger wrote them
([[Temporal Stranger]]). Instead of assuming your old words mean what they mean
to you today, rebuild what your past self meant and map where your thinking has
drifted.

**6c.1** The Self-to-Future-Self transmission mode (1c.1) has a specific
    operationalization: the *Temporal Stranger Protocol*. The practitioner
    treats their past notes, documents, or articulations as the output of a
    Foreign Mind — a Temporal Stranger — and applies the full GMRTI algorithm to
    the task of reconstructing what that mind intended.

**6c.2** This protocol reverses the default reading mode, in which a reader
    assumes continuity of covenant with their past self and assimilates past
    work through the current covenant without checking for drift. The Temporal
    Stranger Protocol instead:

- **6c.2i** Treats past documents as Covenant Declarations from a *t₁* covenant
    that may differ significantly from the current *t₂* covenant.
- **6c.2ii** Performs Generative Reconstruction on those documents against
    **frozen $t_1$ behavioral predictions and worked test cases** archived
    alongside the notes, surfacing internal consistency gaps and covenant drift
    without assuming an uncorrupted $t_1$ oracle.
- **6c.2iii** Produces a divergence report identifying where *t₁* and *t₂*
    edge-structures conflict — which is a direct map of the covenant's drift
    over the intervening period.

**6c.3** The practical value is twofold: it prevents the illusion of
    intellectual continuity where genuine cognitive drift has occurred, and it
    surfaces which of the past self's axiomatic commitments have been silently
    abandoned — which is often where the most significant intellectual
    development has happened, and therefore where the most important insights
    are waiting to be explicitly recognized. `[STABLE]`

**6c.4 — Worked Self-Annotation Trace (Stages 1–4)** `[PROVISIONAL]`

To illustrate an end-to-end Self-Annotation cycle on a concrete artifact:
- **Stage 1 (Covenant Declaration)**: At $t_1$, a developer records *"Caching
  makes the endpoint fast; `TTL = 300s` is invariant."* (Tier 1 cut: `Caching
  [->causal] FastLatency`; `TTL=300s` left untyped as `Other`, with a frozen
  $t_1$ behavioral test: stale reads $< 300\text{s}$ are acceptable).
- **Stage 2 (Generative Reconstruction at $t_2$)**: Six months later, at $t_2$,
  the developer reads the note under a changed compliance regime requiring
  immediate revocation. Pass 1 (Mirror Audit) flags an unstated assumption: does
  `TTL = 300s` mean a hard *normative* SLA or a *procedural* tuning parameter?
- **Stage 3 (Divergence Localization)**: Localized to a Surface/Structural
  **Edge-Type Misattribution** (§2c.3) between $t_1$'s `[->procedural]`
  performance knob and $t_2$'s `[->normative]` compliance rule, verified against
  the frozen $t_1$ stale-read test case.
- **Stage 4 (Targeted Repair & Exit)**: JIT-OM explicitly types `TTL = 300s` as
  `[->procedural]` for latency and adds `[->excludes]` against
  revocation-critical
  endpoints, wrapping the auth-cache subgraph in BTE (§2h). Re-testing against
  the $t_1$ and $t_2$ probes clears the Operational Action Threshold and exits
  via `park()` (`Operational-Park`, §3a.1i).
