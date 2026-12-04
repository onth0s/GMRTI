import Mathlib.Data.Finset.Basic
import GMRTI.Covenant
import GMRTI.Entropy

/-!
# GMRTI Polyphonic Encoding Formal Model

Formal representation of Polyphonic Encoding (§1c.3, §2d, concept_polyphony.yaml)
as multipath transmission over the §8b.1 quotient of semantic covenants.

Proves both weak and strict monotonicity for the quotient-level Hartley ceiling
`H_max(S | Π)`:
- Weak monotonicity: adding a polyphonic path never increases `H_max(S | Π)`.
- Strict reduction: whenever a polyphonic path eliminates at least one previously
  compatible equivalence class while preserving satisfiability, `H_max(S | Π)`
  strictly decreases (driven by the eliminated-class witness; no partition-structure
  axiom is needed).

Note: For prior-weighted Shannon Semantic Entropy `H_s(S | Π, P)`, strict reduction
holds only in expectation over a new constraint (non-negative mutual information),
not pointwise for every realization, since eliminating a high-prior class can
locally increase `H_s`.
-/

namespace GMRTI

/-- A polyphonic path is a non-empty sequence of directed edges providing an
alternative inferential route between concepts. -/
structure PolyphonicPath (V : Type) where
  edges : List (DirectedEdge V)
  nonempty : edges ≠ []

/-- Augment a signal with an additional polyphonic path. -/
def addPolyphonicPath {V : Type} (S : Signal V) (path : PolyphonicPath V) : Signal V where
  constraints := S.constraints ++ path.edges

/-- Adding a polyphonic path preserves all existing signal constraints. -/
theorem addPolyphonicPath_contains {V : Type} (S : Signal V) (path : PolyphonicPath V) :
    ∀ e ∈ S.constraints, e ∈ (addPolyphonicPath S path).constraints := by
  intro e he
  dsimp [addPolyphonicPath]
  exact List.mem_append_left path.edges he

/-- Weak Polyphony Monotonicity Theorem (Quotient Class Count):
Adding a polyphonic path never increases the number of compatible equivalence classes (§8b.1). -/
theorem polyphony_classes_monotone {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) (path : PolyphonicPath V) :
    (compatibleClasses Q (addPolyphonicPath S path)).card ≤ (compatibleClasses Q S).card :=
  compatibleClasses_card_mono Q S (addPolyphonicPath S path) (addPolyphonicPath_contains S path)

/-- Weak Polyphony Monotonicity Theorem (Quotient Hartley Entropy):
Adding a polyphonic path weakly decreases or preserves quotient-level Hartley Semantic
Entropy `H_max(S | Π)` whenever at least one compatible class remains. -/
theorem polyphony_quotient_entropy_weak_monotone {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) (path : PolyphonicPath V)
    (hpos : 0 < (compatibleClasses Q (addPolyphonicPath S path)).card) :
    quotientSemanticEntropy Q (addPolyphonicPath S path) ≤ quotientSemanticEntropy Q S :=
  quotientSemanticEntropy_mono Q S (addPolyphonicPath S path) (addPolyphonicPath_contains S path) hpos

/-- Strict Polyphony Reduction Theorem (Quotient Class Count):
If a polyphonic path eliminates at least one previously compatible equivalence class,
the compatible quotient cardinality strictly shrinks. -/
theorem polyphony_classes_strict_shrink {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) (path : PolyphonicPath V)
    (cls_invalid : Finset (Covenant V))
    (h_mem : cls_invalid ∈ compatibleClasses Q S)
    (h_not : ¬ classSatisfiesSignal cls_invalid (addPolyphonicPath S path)) :
    (compatibleClasses Q (addPolyphonicPath S path)).card < (compatibleClasses Q S).card :=
  compatibleClasses_card_lt_of_eliminated Q S (addPolyphonicPath S path)
    (addPolyphonicPath_contains S path) cls_invalid h_mem h_not

/-- Strict Polyphony Reduction Theorem (Quotient Hartley Entropy):
If a polyphonic path eliminates at least one previously compatible equivalence class
while leaving at least one compatible class, `H_max(S | Π)` strictly decreases. -/
theorem polyphony_quotient_entropy_strict_lt {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) (path : PolyphonicPath V)
    (hpos : 0 < (compatibleClasses Q (addPolyphonicPath S path)).card)
    (cls_invalid : Finset (Covenant V))
    (h_mem : cls_invalid ∈ compatibleClasses Q S)
    (h_not : ¬ classSatisfiesSignal cls_invalid (addPolyphonicPath S path)) :
    quotientSemanticEntropy Q (addPolyphonicPath S path) < quotientSemanticEntropy Q S :=
  quotientSemanticEntropy_strict_lt_of_eliminated Q S (addPolyphonicPath S path)
    (addPolyphonicPath_contains S path) hpos cls_invalid h_mem h_not

end GMRTI
