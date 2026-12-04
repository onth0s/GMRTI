import Mathlib.Data.Finset.Basic
import GMRTI.Covenant
import GMRTI.Entropy

/-!
# GMRTI Refinement Cycle Convergence Formal Model

Formal representation of the Refinement Cycle (§3) as an iterative constraint-injection
process that monotonically contracts the §8b.1 compatible equivalence-class space.
-/

namespace GMRTI

/-- A single step in the Refinement Cycle (§3) augments the signal
with an additional edge constraint produced via Divergence Localization. -/
def refinementStep {V : Type} (S : Signal V) (repair : DirectedEdge V) : Signal V where
  constraints := repair :: S.constraints

/-- Adding a repair constraint preserves all existing constraints. -/
theorem refinementStep_contains {V : Type} (S : Signal V) (repair : DirectedEdge V) :
    ∀ e ∈ S.constraints, e ∈ (refinementStep S repair).constraints := by
  intro e he
  dsimp [refinementStep]
  exact List.mem_cons_of_mem repair he

/-- Refinement Monotonicity (Quotient Class Count): Each targeted repair step
weakly decreases the compatible equivalence-class cardinality (§8b.1). -/
theorem refinement_classes_monotone {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) (repair : DirectedEdge V) :
    (compatibleClasses Q (refinementStep S repair)).card ≤ (compatibleClasses Q S).card :=
  compatibleClasses_card_mono Q S (refinementStep S repair) (refinementStep_contains S repair)

/-- Refinement Entropy Non-increasing Theorem (Quotient Hartley Ceiling):
Under positive compatible class count, each refinement step weakly decreases or
preserves quotient-level Hartley Semantic Entropy `H_max(S | Π)` (§1a.6, §3, §8b.1). -/
theorem refinement_quotient_entropy_nonincreasing {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) (repair : DirectedEdge V)
    (hpos : 0 < (compatibleClasses Q (refinementStep S repair)).card) :
    quotientSemanticEntropy Q (refinementStep S repair) ≤ quotientSemanticEntropy Q S :=
  quotientSemanticEntropy_mono Q S (refinementStep S repair) (refinementStep_contains S repair) hpos

/-- Effective Repair Theorem (Quotient Class Count): If a repair actively discriminates
against at least one currently compatible equivalence class, the compatible quotient
cardinality strictly shrinks. -/
theorem refinement_quotient_effective_strict_shrink {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) (repair : DirectedEdge V)
    (cls_invalid : Finset (Covenant V))
    (h_mem : cls_invalid ∈ compatibleClasses Q S)
    (h_not : ¬ classSatisfiesSignal cls_invalid (refinementStep S repair)) :
    (compatibleClasses Q (refinementStep S repair)).card < (compatibleClasses Q S).card :=
  compatibleClasses_card_lt_of_eliminated Q S (refinementStep S repair)
    (refinementStep_contains S repair) cls_invalid h_mem h_not

/-- Effective Repair Strict Entropy Reduction (Quotient Hartley Ceiling):
If a repair eliminates at least one compatible equivalence class while leaving at
least one compatible class, `H_max(S | Π)` strictly decreases. -/
theorem refinement_quotient_entropy_strict_lt {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) (repair : DirectedEdge V)
    (hpos : 0 < (compatibleClasses Q (refinementStep S repair)).card)
    (cls_invalid : Finset (Covenant V))
    (h_mem : cls_invalid ∈ compatibleClasses Q S)
    (h_not : ¬ classSatisfiesSignal cls_invalid (refinementStep S repair)) :
    quotientSemanticEntropy Q (refinementStep S repair) < quotientSemanticEntropy Q S :=
  quotientSemanticEntropy_strict_lt_of_eliminated Q S (refinementStep S repair)
    (refinementStep_contains S repair) hpos cls_invalid h_mem h_not

end GMRTI
