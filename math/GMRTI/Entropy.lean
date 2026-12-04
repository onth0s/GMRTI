import Mathlib.Data.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import GMRTI.Covenant

/-!
# GMRTI Semantic Entropy Formal Model

Formal representation of Hartley Semantic Entropy H_s(S) as the log-cardinality
of the hypothesis space of receiving-covenant topologies compatible with signal S (§1a.6, §8b.1).
-/

namespace GMRTI

/-- A surface signal specifies relational constraints that a receiving
covenant must satisfy in order to be considered compatible with the signal. -/
structure Signal (V : Type) where
  constraints : List (DirectedEdge V)

/-- A covenant satisfies a signal if it contains all relational edges
prescribed by the signal. -/
def satisfiesSignal {V : Type} [DecidableEq V] (C : Covenant V) (S : Signal V) : Prop :=
  ∀ e ∈ S.constraints, e.type ∈ C.edges e.src e.dst

instance {V : Type} [DecidableEq V] (C : Covenant V) (S : Signal V) :
    Decidable (satisfiesSignal C S) := by
  dsimp [satisfiesSignal]
  infer_instance

/-- Given a finite universe of candidate receiving covenants `U`, the
set of compatible topologies is the sub-finset satisfying the signal. -/
def compatibleCovenants {V : Type} [DecidableEq V]
    (U : Finset (Covenant V)) (S : Signal V) : Finset (Covenant V) :=
  U.filter (fun C ↦ satisfiesSignal C S)

/-- Hartley Semantic Entropy H_s(S) = log₂ |compatibleCovenants| (§1a.6, §8b.1).
Note: In Mathlib, `Real.log 0 = 0`, so both an inconsistent signal (`card = 0`)
and a uniquely decoded signal (`card = 1`) map to `0`. -/
noncomputable def semanticEntropy {V : Type} [DecidableEq V]
    (U : Finset (Covenant V)) (S : Signal V) : ℝ :=
  Real.log ((compatibleCovenants U S).card : ℝ) / Real.log 2

/-- Both `card = 0` (inconsistent signal) and `card = 1` (unique decoding)
yield zero `semanticEntropy` under Mathlib's `Real.log 0 = 0` convention. -/
theorem semanticEntropy_eq_zero_of_card_le_one {V : Type} [DecidableEq V]
    (U : Finset (Covenant V)) (S : Signal V)
    (h : (compatibleCovenants U S).card ≤ 1) :
    semanticEntropy U S = 0 := by
  dsimp [semanticEntropy]
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp h with h0 | h1
  · simp [h0]
  · simp [h1]

/-- Adding constraints to a signal monotonically restricts the compatible topologies. -/
theorem compatible_subset {V : Type} [DecidableEq V]
    (U : Finset (Covenant V)) (S₁ S₂ : Signal V)
    (h : ∀ e ∈ S₁.constraints, e ∈ S₂.constraints) :
    compatibleCovenants U S₂ ⊆ compatibleCovenants U S₁ := by
  intro C hC
  rw [compatibleCovenants, Finset.mem_filter] at hC ⊢
  refine ⟨hC.1, ?_⟩
  intro e he
  exact hC.2 e (h e he)

/-- Monotonicity of candidate count: more constraints yield fewer or equal compatible graphs. -/
theorem compatible_card_mono {V : Type} [DecidableEq V]
    (U : Finset (Covenant V)) (S₁ S₂ : Signal V)
    (h : ∀ e ∈ S₁.constraints, e ∈ S₂.constraints) :
    (compatibleCovenants U S₂).card ≤ (compatibleCovenants U S₁).card :=
  Finset.card_le_card (compatible_subset U S₁ S₂ h)

/-- Semantic entropy is monotonically nonincreasing under constraint accumulation
when the remaining candidate count is positive. -/
theorem semanticEntropy_mono {V : Type} [DecidableEq V]
    (U : Finset (Covenant V)) (S₁ S₂ : Signal V)
    (h : ∀ e ∈ S₁.constraints, e ∈ S₂.constraints)
    (hpos : 0 < (compatibleCovenants U S₂).card) :
    semanticEntropy U S₂ ≤ semanticEntropy U S₁ := by
  dsimp [semanticEntropy]
  have hcard := compatible_card_mono U S₁ S₂ h
  have hpos_real : (0 : ℝ) < ((compatibleCovenants U S₂).card : ℝ) := Nat.cast_pos.mpr hpos
  have hle_real : ((compatibleCovenants U S₂).card : ℝ) ≤ ((compatibleCovenants U S₁).card : ℝ) :=
    Nat.cast_le.mpr hcard
  have hlog : Real.log ((compatibleCovenants U S₂).card : ℝ) ≤ Real.log ((compatibleCovenants U S₁).card : ℝ) :=
    Real.log_le_log hpos_real hle_real
  have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  exact div_le_div_of_nonneg_right hlog (le_of_lt hlog2_pos)

/-- Quotient-level compatibility (§1a.6, §8b.1): an equivalence class `[G_R]`
is compatible with signal `S` iff at least one representative `G ∈ [G_R]` satisfies `S`. -/
def classSatisfiesSignal {V : Type} [DecidableEq V]
    (cls : Finset (Covenant V)) (S : Signal V) : Prop :=
  ∃ C ∈ cls, satisfiesSignal C S

instance {V : Type} [DecidableEq V] (cls : Finset (Covenant V)) (S : Signal V) :
    Decidable (classSatisfiesSignal cls S) := by
  dsimp [classSatisfiesSignal]
  infer_instance

/-- Compatible equivalence classes under the §8b.1 quotient partition. -/
def compatibleClasses {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) : Finset (Finset (Covenant V)) :=
  Q.filter (fun cls ↦ classSatisfiesSignal cls S)

/-- Quotient-level Hartley Semantic Entropy `H_max(S | Π) = log₂ |{[G_R]}|` (§1a.6, §8b.1),
formalizing the uniform-prior upper bound of prior-weighted Shannon Semantic Entropy.
Totalized over `ℝ` via Mathlib's `Real.log 0 = 0`; use `quotientSemanticEntropy?` for
partial semantics where unsatisfiable signals (`card = 0`) are `none` (undefined). -/
noncomputable def quotientSemanticEntropy {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) : ℝ :=
  Real.log ((compatibleClasses Q S).card : ℝ) / Real.log 2

/-- Partial Quotient-level Hartley Semantic Entropy (§1a.6, §8b.1):
returns `none` on Signal Contradiction / Unsatisfiability (`|{[G_R]}| = 0`),
and `some (log₂ |{[G_R]}|)` when at least one equivalence class is compatible. -/
noncomputable def quotientSemanticEntropy? {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) : Option ℝ :=
  if (compatibleClasses Q S).card = 0 then none
  else some (quotientSemanticEntropy Q S)

/-- An unsatisfiable signal (`|{[G_R]}| = 0`) maps to `none` (undefined) rather than `0`. -/
theorem quotientSemanticEntropy?_eq_none_iff {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V) :
    quotientSemanticEntropy? Q S = none ↔ (compatibleClasses Q S).card = 0 := by
  dsimp [quotientSemanticEntropy?]
  split_ifs with h
  · simp [h]
  · simp [h]

/-- A satisfiable signal (`0 < |{[G_R]}|`) yields `some (quotientSemanticEntropy Q S)`. -/
theorem quotientSemanticEntropy?_eq_some_of_pos {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S : Signal V)
    (hpos : 0 < (compatibleClasses Q S).card) :
    quotientSemanticEntropy? Q S = some (quotientSemanticEntropy Q S) := by
  dsimp [quotientSemanticEntropy?]
  have hne : (compatibleClasses Q S).card ≠ 0 := Nat.ne_of_gt hpos
  simp [hne]

/-- Adding constraints to a signal monotonically restricts compatible equivalence classes. -/
theorem compatibleClasses_subset {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S₁ S₂ : Signal V)
    (h : ∀ e ∈ S₁.constraints, e ∈ S₂.constraints) :
    compatibleClasses Q S₂ ⊆ compatibleClasses Q S₁ := by
  intro cls hcls
  rw [compatibleClasses, Finset.mem_filter] at hcls ⊢
  refine ⟨hcls.1, ?_⟩
  rcases hcls.2 with ⟨C, hC_mem, hC_sat⟩
  exact ⟨C, hC_mem, fun e he ↦ hC_sat e (h e he)⟩

/-- Monotonicity of compatible equivalence class count under constraint accumulation. -/
theorem compatibleClasses_card_mono {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S₁ S₂ : Signal V)
    (h : ∀ e ∈ S₁.constraints, e ∈ S₂.constraints) :
    (compatibleClasses Q S₂).card ≤ (compatibleClasses Q S₁).card :=
  Finset.card_le_card (compatibleClasses_subset Q S₁ S₂ h)

/-- Strict contraction of compatible equivalence class count when constraint accumulation
eliminates at least one previously compatible equivalence class. -/
theorem compatibleClasses_card_lt_of_eliminated {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S₁ S₂ : Signal V)
    (h : ∀ e ∈ S₁.constraints, e ∈ S₂.constraints)
    (cls_invalid : Finset (Covenant V))
    (h_mem : cls_invalid ∈ compatibleClasses Q S₁)
    (h_not : ¬ classSatisfiesSignal cls_invalid S₂) :
    (compatibleClasses Q S₂).card < (compatibleClasses Q S₁).card := by
  have hsub := compatibleClasses_subset Q S₁ S₂ h
  have hnot_in : cls_invalid ∉ compatibleClasses Q S₂ := by
    intro hc
    rw [compatibleClasses, Finset.mem_filter] at hc
    exact h_not hc.2
  have hne : compatibleClasses Q S₂ ≠ compatibleClasses Q S₁ := by
    intro heq
    apply hnot_in
    rw [heq]
    exact h_mem
  exact Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsub, hne⟩)

/-- Quotient-level semantic entropy is monotonically nonincreasing under constraint accumulation. -/
theorem quotientSemanticEntropy_mono {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S₁ S₂ : Signal V)
    (h : ∀ e ∈ S₁.constraints, e ∈ S₂.constraints)
    (hpos : 0 < (compatibleClasses Q S₂).card) :
    quotientSemanticEntropy Q S₂ ≤ quotientSemanticEntropy Q S₁ := by
  dsimp [quotientSemanticEntropy]
  have hcard := compatibleClasses_card_mono Q S₁ S₂ h
  have hpos_real : (0 : ℝ) < ((compatibleClasses Q S₂).card : ℝ) := Nat.cast_pos.mpr hpos
  have hle_real : ((compatibleClasses Q S₂).card : ℝ) ≤ ((compatibleClasses Q S₁).card : ℝ) :=
    Nat.cast_le.mpr hcard
  have hlog : Real.log ((compatibleClasses Q S₂).card : ℝ) ≤ Real.log ((compatibleClasses Q S₁).card : ℝ) :=
    Real.log_le_log hpos_real hle_real
  have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  exact div_le_div_of_nonneg_right hlog (le_of_lt hlog2_pos)

/-- Strict contraction of quotient-level Hartley Semantic Entropy `H_max(S | Π)`
when constraint accumulation eliminates at least one compatible equivalence class
while preserving satisfiability (`0 < card`). -/
theorem quotientSemanticEntropy_strict_lt_of_eliminated {V : Type} [DecidableEq V]
    (Q : Finset (Finset (Covenant V))) (S₁ S₂ : Signal V)
    (h : ∀ e ∈ S₁.constraints, e ∈ S₂.constraints)
    (hpos : 0 < (compatibleClasses Q S₂).card)
    (cls_invalid : Finset (Covenant V))
    (h_mem : cls_invalid ∈ compatibleClasses Q S₁)
    (h_not : ¬ classSatisfiesSignal cls_invalid S₂) :
    quotientSemanticEntropy Q S₂ < quotientSemanticEntropy Q S₁ := by
  dsimp [quotientSemanticEntropy]
  have hcard := compatibleClasses_card_lt_of_eliminated Q S₁ S₂ h cls_invalid h_mem h_not
  have hpos_real : (0 : ℝ) < ((compatibleClasses Q S₂).card : ℝ) := Nat.cast_pos.mpr hpos
  have hlt_real : ((compatibleClasses Q S₂).card : ℝ) < ((compatibleClasses Q S₁).card : ℝ) :=
    Nat.cast_lt.mpr hcard
  have hlog : Real.log ((compatibleClasses Q S₂).card : ℝ) < Real.log ((compatibleClasses Q S₁).card : ℝ) :=
    Real.log_lt_log hpos_real hlt_real
  have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  exact div_lt_div_of_pos_right hlog hlog2_pos

end GMRTI
