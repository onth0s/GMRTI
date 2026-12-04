# GMRTI Methodology & Status Markers

This document defines the lifecycle, validation requirements, and epistemic
authority of theoretical claims within the GMRTI framework. It establishes the
non-negotiable behavioral contracts for authoring and refactoring the treatise.

### Ma — Status Markers and Invariant Graduation
**Ma.1** Theoretical claims within GMRTI are tagged with Status Markers. These
    markers record epistemic status, reflexivity, and structural presentation
    role across the treatise and `specs/`:

- `[OPEN]`: A known unresolved design challenge. High semantic entropy is
  expected.
- `[PROVISIONAL]`: A claim held with operational confidence but still open to
  fundamental revision or awaiting authorial closure and transitive Ma.3
  dependency alignment.
- `[STABLE]`: Authorial closure — an epistemic status marking a claim not
  currently undergoing revision in order to prevent infinite regress and
  self-consuming refinement (see §3g.2). Structural centrality (how broadly
  changes propagate) is an orthogonal property tracked by the `specs/`
  dependency graph; any refactor that alters a `[STABLE]` claim must still
  deliberately invoke the Refinement Cycle. *Epistemic boundary*: `[STABLE]`
  marks authorial closure after review and transitive dependency-clean
  integration (Ma.3), not an assertion of metaphysical truth, final proof, or
  permanent immunity from revision.
- `[RECURSIVE]`: A claim that applies to the framework itself and must be
  checked for self-consistency (e.g., the claim that all language is
  high-entropy applies to the language of GMRTI).
- `[ALLEGORY]` (or `[ALLEGORY: <TargetConcept>]`): A concrete domain-specific
  worked instantiation serving as an independent polyphonic-encoding path to an
  abstract target concept (optionally accompanied by an explicit mapping table
  showing relational correspondence).
- `[PLAIN]`: A lossy, non-normative plain-language entry ramp for a section or
  concept, written at a high-school reading level and compiled into the plain
  companion guide (`PEBBLE.md`). Must appear as the first sub-paragraph of a
  section, before any formal notation or jargon is introduced. Never carries an
  epistemic claim and is not a destination-isomorphic polyphonic proof path.

**Ma.2 — Compound Status Markers**

Claims may carry compound markers (e.g., `[STABLE][RECURSIVE]`,
`[PROVISIONAL][ALLEGORY]`) when multiple orthogonal status dimensions intersect:

- **Primary Epistemic Dimension**: `[OPEN]`, `[PROVISIONAL]`, or `[STABLE]`,
  defining the claim's verification stage and invariant authority.
- **Secondary Reflexive / Structural Dimension**:
- `[RECURSIVE]`: Indicates that the claim reflexively binds the GMRTI's own
    authoring, representation, and transmission processes.
- `[ALLEGORY]`: Indicates a concrete polyphonic worked instantiation.
- `[PLAIN]`: Indicates a high-school-level entry ramp compiled into
    `PEBBLE.md`.


In compound forms, the primary epistemic status dictates the claim's invariant
rigidity; the secondary tag specifies its reflexive scope or structural role.
Allegories (`[ALLEGORY]`) without an explicit primary epistemic tag inherit the
epistemic status of their governing parent clause (§0.3).

**Ma.3 — Transitive Invariant Dependency Constraint** `[STABLE]`

No `[STABLE]` claim or specification may rest — **directly or transitively** —
upon a `[PROVISIONAL]` or `[OPEN]` claim without an explicit provisional
dependency boundary declaration. If `[STABLE]` claim $X$ carries a provisional
dependency boundary on `[PROVISIONAL]` claim $Y$, any downstream `[STABLE]`
claim $Z$ depending on $X$ inherits the transitive dependency and must also
declare the provisional boundary on $Y$ (preventing one-hop dependency
laundering). When a `[STABLE]` claim requires support from an evolving concept,
either the upstream concept must graduate to `[STABLE]`, or every dependent
claim along the chain must declare the bounded heuristic scope.

**Ma.4 — Graduation Criteria** `[STABLE]`

A claim graduates from `[PROVISIONAL]` to `[STABLE]` (**authorial attestation of
closure**, not an automated proof) when it satisfies both: (1) explicit
authorial review and closure against active dissonances, and (2) **Transitive
Invariant Dependency (Ma.3)** — all direct and transitive dependencies must be
`[STABLE]`, or every `[PROVISIONAL]`/`[OPEN]` ancestor must be explicitly
declared in a provisional dependency boundary. If either condition fails, the
claim remains `[PROVISIONAL]`.

> [!NOTE]
> **Agentic Context vs. Provenance Tradeoff:** Extended audit logs and
> changelogs are valuable during philosophical development, and in an ideal
> world every claim would retain an explicit provenance and audit track record
> alongside it. In practice, carrying full audit history inside the treatise
> pollutes agentic context windows and degrades signal-to-noise. Because version
> control (`git`) already preserves the complete commit-level history
> implicitly, this repository deliberately trades in-document audit trails for a
> clean current monolith and periodically purges resolved update-cycle logs.
> Scheduled purges of resolved logs (`nuke.ps1`) are exempt from §6b.4's
> length-reduction flag once `refinery/snapshots/` preserves frozen $t_1$
> predictions.

```diagram LR
TITLE: Authorial Closure Gate (Ma.3 + Ma.4)
PROV["PROVISIONAL Claim — Held with operational confidence"]
DEP{"Authorial Review + Transitive Ma.3 — Dependencies STABLE or bounded?"}
STAB("STABLE — Authorial closure (§3g.2)")
HOLD("Remains PROVISIONAL — Unresolved or undeclared dependency")
PROV --> DEP
DEP -->|Yes| STAB
DEP -->|No| HOLD
```
