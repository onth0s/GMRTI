## SECTION 0 — Preamble and Document Conventions

### 0.0 — Why This Exists
`[PLAIN]` Humans are creatures of Science. Think of how practical know-how
grows: cooking food over fire, shaping rock and clay into tools, planting seeds
and tending crops — and passing those lessons along to the next generation.

Humans are creatures of Science. And there must be a Science of Understanding.
It has been long enough. It's time to pass it on to future generations.

### 0.1 Purpose of This Document
`[PLAIN]` When you try to explain an idea to someone, you can never be
completely sure they understood exactly what you meant — and they can't be sure
either. The GMRTI is a step-by-step method for finding where that gap is, naming
it, and closing it as tightly as the situation requires.

This document articulates the General Method for Refinement and Transmission of
Ideas (GMRTI) as a unified, operational framework for diagnosing and repairing
semantic divergence without sacrificing diagnostic precision.

Its core structural commitments are:

1. **Tiered Edge Taxonomy Economy:** Using a lightweight tiered approach
   (coarse cut for Covenant Declaration vs. finer cut via JIT-OM for
   misattribution repair) to prevent classification overhead from blocking
   transmission.
2. **Mirror-to-Generative Transition:** Formalizing the Divergence Report with
   an explicit artifact template to make the transition operational.
3. **Syntactic Edge-Forcing (§2g):** Requiring explicit primary relational
   operators in formalized declarations.
4. **Empirical Validation Protocol for Semantic Entropy (§1a, §2f):** Specifying
   an empirical protocol for the Semantic Entropy Metric by counting Polyphonic
   Encoding paths to reach Operational Parking (trial data pending validation).
   `[OPEN]`
5. **Meta-DRC Alignment (§3c.2, §3e.1v):** Codifying the protocol to handle
   divergence over Domain Risk Coefficient classification itself.
6. **Local Authoring Instantiation (Non-Normative):** As a local repository
   practice (external to the GMRTI method itself), this treatise is authored
   under concept specifications (`specs/`), formal Status Markers
   (`METHODOLOGY.md`), and the Ratified Execution Protocol (`REFINEMENT.md`) to
   manage structural debt.

A standalone Lean 4 formal verification package — proving quotient-level
Hartley-ceiling monotonicity ($H_{\max}(S \mid \Pi)$), refinement contraction
under constraint accumulation, and continuous EMA tracking lag bounds — is
maintained in `math/` as a satellite artifact and is explicitly outside the
scope of this treatise.

```table
TITLE: Companion Repository Artifacts (Non-Normative)
| Artifact | Role |
|---|---|
| `specs/` | Machine-readable YAML concept specifications and dependency graph |
| `METHODOLOGY.md` | Appendix M: Status Markers (`Ma.1`–`Ma.4`) and graduation criteria |
| `REFINEMENT.md` | Appendix R: Ratified Execution Protocol (REP) and verification boundaries |
| `ARCHITECTURE.md` | Appendix A: Irreducible domain entities (`Aa.1`–`Aa.19`) |
| `GLOSSARY.md` | Canonical term definitions resolved via `[[wikilinks]]` |
| `DISSONANCE.md` / `DECISIONS.md` | Active audit findings and resolved architectural decisions |
| `refinery/` | Working audit workspace (`refinery/DISSONANCE.md`, `refinery/snapshots/`) |
| `PLAN.md` | Roadmap for upcoming iterations |
| `README.md` / `AGENTS.md` | Repository entry point and authoring invariants |
| `build.ps1` | Local formatting, compilation, `mdd` HTML build, and test runner |
```

### 0.2 Alphanumerical Convention
`[PLAIN]` The sections in this document are numbered so that any specific claim
can be pointed to precisely — like a street address for ideas. If you want to
challenge, quote, or repair something, you cite its address.

Preamble subsections `0.0`–`0.3` precede the body numbering; all treatise body
sections follow the pattern `N`, `Na`, `Na.1`, `Na.1i` for four levels of depth:

- `N` — Major division (e.g. `3`, or Appendices `A`, `M`, `R`)
- `Na` — Named subsection (e.g. `3a`, `Ma`)
- `Na.1` — Numbered clause within subsection (e.g. `3a.1`, `Ma.1`)
- `Na.1i` — Roman-numeral sub-clause (e.g. `3a.1i`, `2e.5i`)

When pointing to a specific dissonance or claim for critique, cite the shortest
address that uniquely identifies it. Numeric clause addresses (`§Na.1`) identify
clauses within the current compiled revision only and are not stable across
revisions; cross-revision Drift Logging (§4b.1ii) and external verification
artifacts anchor to stable semantic concept IDs (`specs/`) and glossary terms.

### 0.3 Status Markers
`[PLAIN]` Every claim in this document carries a small tag showing how settled
it is — whether it is load-bearing, still being tested, an open puzzle, or a
plain-language example. That way you always know which parts are bedrock and
which parts are still under construction.

- `[STABLE]` — Epistemic closure: settled through authorial review and
  transitive `Ma.3` dependency cleanliness (not currently being revised to
  avoid infinite regress per §3g.2). Does not conflate structural centrality
  (tracked in `specs/`) with epistemic settlement, and is not an assertion of
  metaphysical truth or final proof
- `[PROVISIONAL]` — Held with confidence but open to revision
- `[OPEN]` — Known gap; active work needed
- `[RECURSIVE]` — Applies to the framework itself; check for reflexivity
- `[ALLEGORY]` — Concrete domain-specific instantiation serving as an
  independent polyphonic-encoding path to an abstract target
- `[PLAIN]` — Lossy, non-normative plain-language entry ramp compiled into
  `PEBBLE.md` at a high-school reading level; not an epistemic invariant or
  destination-isomorphic polyphonic proof path

**Marker Inheritance Rule:** A parent heading's epistemic status marker
(`[`STABLE`]`, `[`PROVISIONAL`]`, `[`OPEN`]`) sets the default for its untagged
child sub-clauses and allegories; any child tag overrides the parent default,
and any `[`STABLE`]` parent with `[`PROVISIONAL`]` or `[`OPEN`]` children is
governed by `Ma.3` dependency boundaries.

```table
TITLE: Treatise Status Marker Reference
| Marker | Dimension | Meaning |
|---|---|---|
| `[STABLE]` | Epistemic | Authorial closure + Ma.3 dependency-clean (§3g.2); orthogonal to structural centrality |
| `[PROVISIONAL]` | Epistemic | Held with operational confidence; open to revision pending audit |
| `[OPEN]` | Epistemic | Known unresolved gap; active work needed |
| `[RECURSIVE]` | Reflexive | Applies to the GMRTI framework itself; check for self-consistency |
| `[ALLEGORY]` | Structural | Concrete domain-bounded polyphonic path to an abstract target |
| `[PLAIN]` | Structural | High-school-accessible entry ramp compiled into `PEBBLE.md` |
```
