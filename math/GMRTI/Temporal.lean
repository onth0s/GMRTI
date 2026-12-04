import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# GMRTI Dynamic Re-Anchoring & Lag-Bounded Tracking Formal Model

Formal representation of the Exponential Smoothing heuristic for Artifact Anchors
and verification of the Lag-Bounded Tracking Principle (§4b.3, concept_artifact_anchor.yaml).
-/

namespace GMRTI

/-- Exponential Moving Average update rule (§4b.3):
A_{t+1} = (1 - lambda) A_t + lambda D_t -/
def emaUpdate (lambda : ℝ) (A D : ℝ) : ℝ :=
  (1 - lambda) * A + lambda * D

/-- Error recurrence identity:
The one-step error e_{t+1} = A_{t+1} - D_{t+1} equals (1 - lambda) e_t - (D_{t+1} - D_t). -/
theorem ema_error_recurrence (lambda : ℝ) (A D D_next : ℝ) :
    (emaUpdate lambda A D) - D_next = (1 - lambda) * (A - D) - (D_next - D) := by
  dsimp [emaUpdate]
  ring

/-- One-step error bound under bounded step drift |D_{t+1} - D_t| ≤ δ. -/
theorem ema_error_bound_step (lambda : ℝ) (hlambda_nonneg : 0 ≤ 1 - lambda) (A D D_next : ℝ) (δ : ℝ)
    (h_drift : |D_next - D| ≤ δ) :
    |(emaUpdate lambda A D) - D_next| ≤ (1 - lambda) * |A - D| + δ := by
  rw [ema_error_recurrence]
  have h_tri := abs_sub ((1 - lambda) * (A - D)) (D_next - D)
  refine le_trans h_tri ?_
  rw [abs_mul, abs_of_nonneg hlambda_nonneg]
  exact add_le_add_left h_drift ((1 - lambda) * |A - D|)

/-- Invariant bound: If the tracking error satisfies |A - D| ≤ δ / lambda,
then the updated error satisfies |A_{t+1} - D_{t+1}| ≤ δ / lambda. -/
theorem ema_steady_state_invariant (lambda δ : ℝ) (hlambda_pos : 0 < lambda) (hlambda_le : lambda ≤ 1)
    (A D D_next : ℝ) (h_drift : |D_next - D| ≤ δ)
    (h_bound : |A - D| ≤ δ / lambda) :
    |(emaUpdate lambda A D) - D_next| ≤ δ / lambda := by
  have h1 : 0 ≤ 1 - lambda := sub_nonneg.mpr hlambda_le
  have h_step := ema_error_bound_step lambda h1 A D D_next δ h_drift
  refine le_trans h_step ?_
  have h_scaled : (1 - lambda) * |A - D| ≤ (1 - lambda) * (δ / lambda) :=
    mul_le_mul_of_nonneg_left h_bound h1
  have h_comb : (1 - lambda) * (δ / lambda) + δ = δ / lambda := by
    calc (1 - lambda) * (δ / lambda) + δ
      _ = (1 - lambda) * (δ / lambda) + lambda * (δ / lambda) := by
          congr 1
          rw [mul_div_cancel₀ δ (ne_of_gt hlambda_pos)]
      _ = ((1 - lambda) + lambda) * (δ / lambda) := by ring
      _ = 1 * (δ / lambda) := by ring
      _ = δ / lambda := one_mul (δ / lambda)
  linarith

/-- Lag-Bounded Tracking Principle (§4b.3):
The lag of the updated anchor relative to the current reference declaration
|A_{t+1} - D_t| is bounded by δ * (1 - lambda) / lambda whenever the prior error is within steady state. -/
theorem lag_bounded_tracking_principle (lambda δ : ℝ) (hlambda_le : lambda ≤ 1)
    (A D : ℝ) (h_bound : |A - D| ≤ δ / lambda) :
    |(emaUpdate lambda A D) - D| ≤ δ * (1 - lambda) / lambda := by
  have h_eq : (emaUpdate lambda A D) - D = (1 - lambda) * (A - D) := by
    dsimp [emaUpdate]
    ring
  rw [h_eq, abs_mul, abs_of_nonneg (sub_nonneg.mpr hlambda_le)]
  have h_ineq : (1 - lambda) * |A - D| ≤ (1 - lambda) * (δ / lambda) :=
    mul_le_mul_of_nonneg_left h_bound (sub_nonneg.mpr hlambda_le)
  have h_div : (1 - lambda) * (δ / lambda) = δ * (1 - lambda) / lambda := by ring
  rwa [h_div] at h_ineq

/-- Geometric decay of initial transient offset (§4b.3): for `0 ≤ lambda ≤ 1`,
`(1 - lambda)^t` is bounded in `[0, 1]` and nonincreasing in `t`. -/
theorem ema_transient_decay_nonincreasing (lambda : ℝ)
    (hlambda_nonneg : 0 ≤ lambda) (hlambda_le : lambda ≤ 1) (t : ℕ) :
    (1 - lambda) ^ (t + 1) ≤ (1 - lambda) ^ t := by
  have h1_nonneg : 0 ≤ 1 - lambda := sub_nonneg.mpr hlambda_le
  have h1_le : 1 - lambda ≤ 1 := sub_le_self 1 hlambda_nonneg
  calc (1 - lambda) ^ (t + 1)
    _ = (1 - lambda) ^ t * (1 - lambda) := pow_succ (1 - lambda) t
    _ ≤ (1 - lambda) ^ t * 1 := mul_le_mul_of_nonneg_left h1_le (pow_nonneg h1_nonneg t)
    _ = (1 - lambda) ^ t := mul_one ((1 - lambda) ^ t)

/-- Gradual-drift reset immunity (§4b.3): when per-step innovation is bounded by `δ ≤ Δ_step`,
the innovation reset gate `|D_t - D_{t-1}| > Δ_step` never triggers. -/
theorem gradual_drift_never_triggers_reset (δ Δ_step D_prev D_curr : ℝ)
    (h_drift : |D_curr - D_prev| ≤ δ) (h_regime : δ ≤ Δ_step) :
    ¬ (|D_curr - D_prev| > Δ_step) := by
  linarith

/-- Recursive EMA anchor trajectory starting from an arbitrary initial anchor `A₀`
under declaration sequence `D : ℕ → ℝ`. -/
def emaSeq (lambda A₀ : ℝ) (D : ℕ → ℝ) : ℕ → ℝ
  | 0 => A₀
  | t + 1 => emaUpdate lambda (emaSeq lambda A₀ D t) (D t)

/-- Closed-form tracking error bound from an arbitrary initial state `A₀` (§4b.3):
for `0 < lambda ≤ 1` and bounded per-step drift `|D_{k+1} - D_k| ≤ δ`, the tracking error
decomposes into a geometrically decaying transient `(1 - lambda)^t |A₀ - D₀|` plus
the steady-state ceiling `(1 - (1 - lambda)^t) * (δ / lambda)`. -/
theorem emaSeq_error_bound (lambda δ A₀ : ℝ) (D : ℕ → ℝ)
    (hlambda_pos : 0 < lambda) (hlambda_le : lambda ≤ 1)
    (h_drift : ∀ k, |D (k + 1) - D k| ≤ δ) (t : ℕ) :
    |emaSeq lambda A₀ D t - D t| ≤
      (1 - lambda) ^ t * |A₀ - D 0| + (1 - (1 - lambda) ^ t) * (δ / lambda) := by
  induction t with
  | zero =>
    simp [emaSeq]
  | succ t ih =>
    have h1 : 0 ≤ 1 - lambda := sub_nonneg.mpr hlambda_le
    have h_step := ema_error_bound_step lambda h1 (emaSeq lambda A₀ D t) (D t) (D (t + 1)) δ (h_drift t)
    dsimp [emaSeq]
    refine le_trans h_step ?_
    have h_scaled := mul_le_mul_of_nonneg_left ih h1
    have h_alg :
        (1 - lambda) * ((1 - lambda) ^ t * |A₀ - D 0| + (1 - (1 - lambda) ^ t) * (δ / lambda)) + δ =
          (1 - lambda) ^ (t + 1) * |A₀ - D 0| + (1 - (1 - lambda) ^ (t + 1)) * (δ / lambda) := by
      have h_ne : lambda ≠ 0 := ne_of_gt hlambda_pos
      calc (1 - lambda) * ((1 - lambda) ^ t * |A₀ - D 0| + (1 - (1 - lambda) ^ t) * (δ / lambda)) + δ
        _ = (1 - lambda) * ((1 - lambda) ^ t * |A₀ - D 0| + (1 - (1 - lambda) ^ t) * (δ / lambda)) +
              lambda * (δ / lambda) := by
              congr 1
              exact (mul_div_cancel₀ δ h_ne).symm
        _ = (1 - lambda) ^ (t + 1) * |A₀ - D 0| + (1 - (1 - lambda) ^ (t + 1)) * (δ / lambda) := by
              rw [pow_succ']
              ring
    linarith

/-- Post-update lag bound from an arbitrary initial state `A₀` (§4b.3):
`|A_{t+1} - D_t| ≤ (1 - lambda)^(t+1) |A₀ - D₀| + δ * (1 - lambda) / lambda`. -/
theorem emaSeq_lag_bound (lambda δ A₀ : ℝ) (D : ℕ → ℝ)
    (hlambda_pos : 0 < lambda) (hlambda_le : lambda ≤ 1) (hδ_nonneg : 0 ≤ δ)
    (h_drift : ∀ k, |D (k + 1) - D k| ≤ δ) (t : ℕ) :
    |emaSeq lambda A₀ D (t + 1) - D t| ≤
      (1 - lambda) ^ (t + 1) * |A₀ - D 0| + δ * (1 - lambda) / lambda := by
  have h1 : 0 ≤ 1 - lambda := sub_nonneg.mpr hlambda_le
  have h_eq : emaSeq lambda A₀ D (t + 1) - D t = (1 - lambda) * (emaSeq lambda A₀ D t - D t) := by
    dsimp [emaSeq, emaUpdate]
    ring
  rw [h_eq, abs_mul, abs_of_nonneg h1]
  have h_err := emaSeq_error_bound lambda δ A₀ D hlambda_pos hlambda_le h_drift t
  have h_scaled := mul_le_mul_of_nonneg_left h_err h1
  have h_pow_nonneg : 0 ≤ (1 - lambda) ^ t := pow_nonneg h1 t
  have h_div_nonneg : 0 ≤ δ / lambda := div_nonneg hδ_nonneg (le_of_lt hlambda_pos)
  have h_drop : (1 - (1 - lambda) ^ t) * (δ / lambda) ≤ δ / lambda := by
    nlinarith
  have h_drop_scaled :
      (1 - lambda) * ((1 - (1 - lambda) ^ t) * (δ / lambda)) ≤ (1 - lambda) * (δ / lambda) :=
    mul_le_mul_of_nonneg_left h_drop h1
  have h_pow : (1 - lambda) * ((1 - lambda) ^ t * |A₀ - D 0|) =
      (1 - lambda) ^ (t + 1) * |A₀ - D 0| := by
    rw [pow_succ']
    ring
  have h_div : (1 - lambda) * (δ / lambda) = δ * (1 - lambda) / lambda := by ring
  linarith

/-- Transient decay to zero (§4b.3): for `0 < lambda ≤ 1`, `(1 - lambda)^t → 0` as `t → ∞`. -/
theorem ema_transient_tendsto_zero (lambda : ℝ)
    (hlambda_pos : 0 < lambda) (hlambda_le : lambda ≤ 1) :
    Filter.Tendsto (fun t : ℕ ↦ (1 - lambda) ^ t) Filter.atTop (nhds 0) :=
  tendsto_pow_atTop_nhds_zero_of_lt_one (sub_nonneg.mpr hlambda_le) (by linarith)

/-- Asymptotic Lag-Bounded Tracking from arbitrary initial state `A₀` (§4b.3):
for every `ε > 0`, there exists `N` such that for all `t ≥ N`,
`|A_{t+1} - D_t| ≤ δ * (1 - lambda) / lambda + ε`
(formalizing `limsup_{t → ∞} |A_{t+1} - D_t| ≤ δ (1 - lambda) / lambda`). -/
theorem emaSeq_lag_eventually_le (lambda δ A₀ : ℝ) (D : ℕ → ℝ)
    (hlambda_pos : 0 < lambda) (hlambda_le : lambda ≤ 1) (hδ_nonneg : 0 ≤ δ)
    (h_drift : ∀ k, |D (k + 1) - D k| ≤ δ) (ε : ℝ) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ t ≥ N,
      |emaSeq lambda A₀ D (t + 1) - D t| ≤ δ * (1 - lambda) / lambda + ε := by
  have h_tendsto :
      Filter.Tendsto (fun t : ℕ ↦ (1 - lambda) ^ (t + 1) * |A₀ - D 0|) Filter.atTop (nhds 0) := by
    have h0 := (ema_transient_tendsto_zero lambda hlambda_pos hlambda_le).comp
      (Filter.tendsto_add_atTop_nat 1)
    simpa using h0.mul_const |A₀ - D 0|
  rw [Metric.tendsto_atTop] at h_tendsto
  rcases h_tendsto ε hε with ⟨N, hN⟩
  refine ⟨N, fun t ht ↦ ?_⟩
  have h_dist := hN t ht
  rw [Real.dist_eq, sub_zero] at h_dist
  have h_nonneg : 0 ≤ (1 - lambda) ^ (t + 1) * |A₀ - D 0| :=
    mul_nonneg (pow_nonneg (sub_nonneg.mpr hlambda_le) (t + 1)) (abs_nonneg _)
  rw [abs_of_nonneg h_nonneg] at h_dist
  have h_lag := emaSeq_lag_bound lambda δ A₀ D hlambda_pos hlambda_le hδ_nonneg h_drift t
  linarith

end GMRTI
