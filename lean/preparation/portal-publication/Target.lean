import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Logic.Equiv.Basic

open scoped Classical

def qCutWeight {n : ℕ} (w : Fin n → Fin n → ℝ) : Prop :=
  (∀ i, w i i = 0) ∧ ∀ i j, w i j = w j i ∧ 0 ≤ w i j

noncomputable def qCutEdges {n : ℕ} (w : Fin n → Fin n → ℝ) : ℕ :=
  (Finset.univ.filter (fun e : Fin n × Fin n => e.1 < e.2 ∧ w e.1 e.2 ≠ 0)).card

noncomputable def qCutEnergy {n p : ℕ} (w : Fin n → Fin n → ℝ)
    (ψ : (Fin n → Fin p) → ℂ) : ℝ :=
  ∑ i, ∑ j, if i < j then
    w i j * ((∑ x, ‖ψ x - ψ (x ∘ Equiv.swap i j)‖ ^ 2) / 2)
  else 0

def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, 2 ≤ n →
    ∀ w : Fin n → Fin n → ℝ, qCutWeight w →
    ∀ ε : ℝ, 0 < ε → ε < 1 →
    ∃ u : Fin n → Fin n → ℝ, qCutWeight u ∧
      (∀ i j, w i j = 0 → u i j = 0) ∧
      (qCutEdges u : ℝ) ≤ C * n / ε ^ 2 ∧
      ∀ p : ℕ, 2 ≤ p → ∀ ψ : (Fin n → Fin p) → ℂ,
        (1 - ε) * qCutEnergy w ψ ≤ qCutEnergy u ψ ∧
        qCutEnergy u ψ ≤ (1 + ε) * qCutEnergy w ψ
