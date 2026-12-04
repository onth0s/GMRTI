# GMRTI Adversarial Audit Log: Dissonance Report

# DISSONANCE.md

Audit target: `GMRTI_1796319460_mdd.md` (v0.9 candidate, 3,250 lines, ~24k
words) Audit date: 2026-12-04 Method: full read plus scripted checks (headings,
§ cross-refs, glossary links, marker counts, fence balance, tail-duplication
heuristic). Line numbers refer to the audited file. Scope: logs gaps only
(Ra.1). Resolutions belong in `DECISIONS.md`.

Severity: **H** blocks `[STABLE]` claims or breaks the artifact. **M** internal
contradiction or unsupported claim. **L** polish.

---

## A. Artifact integrity

### D-01 — Tail-duplication corruption (H)
- **Where:** 64+ lines. Detected: 27, 62, 64, 66, 69, 71, 313, 507, 512, 556,
  613, 618, 855, 859, 862, 876, 879, 923, 927, 1084, 1279, 1282, 1286, 1329,
  1383, 1388, 1431, 1433, 1448, 1712, 1716, 1720, 1817, 1820, 1823, 1829, 1834,
  1839, 1872, 1887, 1920, 1923, 2003, 2005, 2149, 2152, 2179, 2183, 2318, 2322,
  2373, 2393, 2397, 2718, 2728, 2731, 2808, 2815, 2827, 2832, 2841
- **Observation:** line ends with a fragment repeating the tail of its last word
  (`transmission.smission.`). The detector is incomplete; it misses cases such
  as 195, 205, 310, 317, 429, 439, 448, 560, 567, 608.
- **Cause:** unknown. Likely the export or rewrap step.
- **Acceptance:** no line whose final token repeats a suffix of the preceding
  text. Add this as a check under Rc.3.

### D-02 — Corrupted LaTeX (H)
- **Where:** 1741, 1743–1745, 1751, 2351–2354, 2376
- **Observation:** stray fragments after `$$` closers (`$$} - A_t)$$`,
  `$$mbda}{\lambda}$$`), an orphan `1]$` line, and a split `\text{Cost}`
  expression. The EMA update, the lag bound, and the Self-Consuming Clause will
  not render.
- **Acceptance:** every `$$…$$` and `$…$` block parses.

### D-03 — Doubled status markers (L)
- **Where:** 886 (`[STABLE]. [STABLE]`), 1373, 2331, 2360
- **Acceptance:** one marker per claim.

---

## B. Internal contradictions

### D-04 — Edge-type count inconsistent (M)
- **Where:** "10-type/ten": 523, 1057, 1340. "eight operators": 1531. "8-type
  taxonomy": 3092.
- **Also:** glossary *Primitive Covenant* (3139–3146) and the MIB diagram
  (821–828) omit `excludes` and `mereological`, contradicting 2e.5ii (784–797).
- **Acceptance:** one operator count and one derivation story (primitive /
  derived / negotiated) used everywhere.

### D-05 — Protocol state machine incomplete (M)
- **Where:** 1531–1571
- **Observation:** state set includes `Operational-Park` and `Irreducible`, but
  no act enters either. The marginal-yield exit (3a.1iii) has no transition.
  `reopen()` cannot leave `Operational-Park`. Only `reject` reaches
  `Terminated`.
- **Acceptance:** every state reachable and exitable, or explicitly marked
  terminal. Every §3a.1 termination condition maps to a transition.

### D-06 — Ma.3 violations by the document's own rule (H)
- **Where:**
- Glossary *Operational Parking* (3216–3218) is `[STABLE]` and depends on
    *Operational Action Threshold* (`[PROVISIONAL]`, §3c.3) with no boundary
    tag.
- *Meta-DRC Divergence* is `[STABLE]` in the glossary (3034–3039) and in §3c.2
    (1390–1399), but its repair §3e.1v (1507) is `[PROVISIONAL]`.
- **Acceptance:** Rc.3 transitive check run over the whole file with zero
  untagged `[STABLE]` → `[PROVISIONAL]` edges.

### D-07 — Graduation gate cannot fail (M)
- **Where:** Ma.4 (2768–2774) and diagram (2786–2793)
- **Observation:** the diagram has no "No" branch. The text passes if every
  ancestor is `[STABLE]` or *declared*, so declaration alone suffices.
  `[STABLE]` therefore records authorial attestation, not a checked status.
- **Acceptance:** a stated failing condition, or an explicit statement that
  `[STABLE]` is attestation only.

### D-08 — `[OPEN]` defined, never used (M)
- **Where:** defined 109, 123, 2714. 153 `[STABLE]`, 56 `[PROVISIONAL]`, 0
  `[OPEN]`.
- **Known gaps carried as other markers or prose:**
- self-audit cycle incomplete (1987)
- multi-party Meta-DRC deferred (1509)
- Bad Actor and TCA deferred (1652–1654)
- Self-to-Other dialogue deferred (375–377)
- **Acceptance:** each known gap carries `[OPEN]`, or the marker is retired.

### D-09 — DRC glossary wording (L)
- **Where:** 3026–3027 ("inversely proportional to interpretive charity")
- **Observation:** proportionality implies unbounded charity at DRC = 0 and
  nonzero charity at DRC = 1. The intended relation is monotone decreasing.
- **Acceptance:** wording matches 3a.4.

---

## C. Substantive gaps

### D-10 — v0.9 scope vs. stated purpose (H)
- **Where:** 1c.4 (367–377); 7c.3 (2253–2260); 3e.1v; 3g.4; §7d; §2d
- **Observation:** v0.9 targets Self-Annotation (N=1). The stated purpose
  (accurate disagreement between parties, feeding GMCR) and much of the
  machinery are multi-party and deferred. No argument is given that N=1 results
  transfer to multi-party settings.
- **Acceptance:** a stated transfer argument, or the purpose claims are scoped
  to what v0.9 covers.

### D-11 — No worked example or trial data (H)
- **Where:** 0.1 item 4 (line 67, "Empirical Validation of Semantic Entropy");
  6a.3 (1987)
- **Observation:** the document contains no end-to-end application of the
  algorithm and no data. Item 4 specifies a protocol, not a result.
- **Acceptance:** at least one complete Self-Annotation cycle (Stages 1–4,
  termination condition named) on a real artifact, included in the treatise.

### D-12 — Path-Stripping at N=1 (H)
- **Where:** 924–927, 929–932 (and 2f.5iv `[STABLE]` claim "transforming it from
  a structural limit into a testable boundary"); 937–948; 950–956
- **Observation:**
- A stateful single author cannot isolate paths. The text concedes a "weaker
    diagnostic signal" but keeps the strong claim.
- The Tier 1 prescreen (in-degree ≥ 2 and out-degree ≥ 2) flags nearly every
    node in a dense graph.
- The hub rule (void only if *all* paths fail) lets a node escape detection by
    being classified as polysemous.
- **Acceptance:** the claim is scoped to the split-cohort regime, or an N=1
  detection criterion with a stated false-negative rate is given. The prescreen
  has a specificity bound. Hub classification is auditable.

### D-13 — Entropy formalism is not operational (M)
- **Where:** 222–264; 8b.1 (2492–2519); 1633; 1a.2 (142–145); glossary
  *Metaagnosticism* (2927–2934)
- **Observation:**
- H_s depends on Π and P, and neither is specified for any case.
- The proxy is admitted to be a two-sided confounded estimator.
- Nothing in Stages 1–5 uses H_s numerically.
- "Uncomputable" (1633) and the universal non-identity claim (1a.2) assert what
    the glossary says is operationally unverifiable.
- **Acceptance:** one worked numeric computation of H_s on a toy signal, or H_s
  is downgraded to `[PROVISIONAL]`/analogy. "Uncomputable" is proved, replaced,
  or removed. 1a.2 is stated as an empirical premise.

### D-14 — Edge formalism presupposes endpoints (M)
- **Where:** 2a.1 (397–404) vs 2a.4i–iii (426–439)
- **Observation:** edges are defined as `(src, dst, τ, w)` while nodes are
  denied as pre-existing. The "object-free category theory" grounding (430–434)
  is asserted, not constructed.
- **Acceptance:** a definition in which endpoints derive from edges, or the
  formal definition is flagged as a convenience notation.

### D-15 — Meta-DRC regress and Bad Actor exclusion (M)
- **Where:** 1395–1399, 3e.1v (1507–1518); 3a.4 (1288–1293); 3g.4 (1649–1673);
  3a.3 (1241)
- **Observation:**
- "Commensurate stake" requires the normative judgment that 3a.4 says the
    framework will not make. No decider is named, so the regress is unresolved.
- "Bad Actor" is a status label that ends cooperation, in a framework claiming
    normative neutrality.
- TCA is a consistency checker, in tension with "not a compiler" (3a.3).
- Declared inconsistent subgraphs are the norm for human covenants.
- **Acceptance:** a named adjudicator for "commensurate", a non-moralized term,
  and a reconciliation of TCA with 3a.3.

### D-16 — Compression rule shields the document (M)
- **Where:** 6b.4 (2049–2113); Aa.13 (2660–2664); glossary *Allegory*
  (3056–3063)
- **Observation:**
- Protection attaches to tagged paths, so the author can make any passage
    prune-proof by tagging it.
- "Observed empirically" (2052) cites no data.
- Marginal cost of an extra path is asserted as small, yet the same section caps
    expansion for context-budget reasons.
- Allegories are called functorial but none gives a mapping F.
- **Acceptance:** an untagged-path test that cannot be satisfied by tagging
  alone, a cited observation or removal of "empirically", and at least one
  allegory with an explicit mapping table.

### D-17 — Overreach in §7 (M)
- **Where:** 7b.2 (2209–2213, Fermi Paradox); 7c.2 (2246–2251)
- **Observation:**
- No argument connects the Fermi claim to the framework.
- 7c.2 shows only that an omniscient shared covenant would admit no new ideas. A
    snapshot of alignment does not preclude novelty.
- **Acceptance:** each argued or cut.

---

## D. Lower priority

### D-18 — Treatise mixed with repository operations (L)
- **Where:** 0.1 item 6 (72–75, CLDS listed as a structural commitment of the
  method); 0.1 (77–79, Lean 4 package with no stated theorem); Appendix R (2828
  "You", 2835 "DO NOT PROCEED", 2861 `build.ps1`); body references to
  `refinery/`, `specs/`, `PEBBLE.md`
- **Observation:** authoring tooling is described as part of the method, and
  external files carry load-bearing definitions without being included.
- **Acceptance:** tooling moved out of the normative text or labeled
  non-normative. Any Lean claim names what is proved.

### D-19 — EMA lag bound validity condition (L)
- **Where:** 4b.3 (1742–1751)
- **Observation:** the bound δ(1−λ)/λ is algebraically correct, but d ∈ [0,1]
  and it exceeds 1 when δ > 0.176 at λ = 0.15. It also assumes averaging in a
  metric space, whereas the anchor is a discrete hypergraph. The text concedes
  this as a heuristic but still states the bound as a principle.
- **Acceptance:** the validity range of δ is stated next to the bound.

---

## Verified as consistent (no action)
- All `§` cross-references resolve, except the placeholder `Na.1`.
- Code fences are balanced (64).
- Glossary wikilinks resolve, except one escaped-pipe case (`JIT-OM…\|JIT-OM`,
  line 640).
- EMA algebra and the 0.85¹⁵ ≈ 0.087 figure check out.
