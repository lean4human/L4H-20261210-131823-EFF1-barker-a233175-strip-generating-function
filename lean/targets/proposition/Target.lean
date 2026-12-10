import Mathlib.Tactic
import Mathlib.RingTheory.PowerSeries.Basic

/-- Row-major first appearances for the OEIS A233175 arrays. -/
def hardinA233175Normal {n : ℕ} (A : Fin 2 × Fin n → Fin 6) : Prop :=
  ∀ p,
    ((A p = 2 ∨ A p = 3 ∨ A p = 4) →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 1) ∧
    (A p = 3 →
      ∃ q, q.1.val * n + q.2.val < p.1.val * n + p.2.val ∧ A q = 2)

private def hardinA233175Legal {n : ℕ} (A : Fin 2 × Fin n → Fin 6) : Prop :=
  (∃ j : Fin n, j.val = 0 ∧ A (0, j) = 0) ∧
  (∀ (j : Fin n) (h : j.val + 1 < n) (r s : Fin 2),
    A (r, j) ≠ A (s, ⟨j.val + 1, h⟩) ∧
      (A (r, j)).val + (A (s, ⟨j.val + 1, h⟩)).val ≠ 5) ∧ hardinA233175Normal A

instance hardinA233175DecidableNormal {n : ℕ} (A : Fin 2 × Fin n → Fin 6) : Decidable (hardinA233175Normal A) :=
  inferInstanceAs (Decidable (∀ _p : Fin 2 × Fin n, (_ → _) ∧ (_ → _)))

private instance hardinA233175DecidableLegal {n : ℕ} (A : Fin 2 × Fin n → Fin 6) : Decidable (hardinA233175Legal A) :=
  inferInstanceAs (Decidable ((_ : Prop) ∧ (_ : Prop) ∧ (_ : Prop)))

/-- The literal filtered count, including the zero value at width zero. -/
def hardinA233175Count (n : ℕ) : ℕ :=
  (Finset.univ.filter (fun A : Fin 2 × Fin n → Fin 6 => hardinA233175Legal A)).card

open PowerSeries

/-- Barker’s generating-function conjecture in OEIS A233175. -/
def wishpool_target_prop : Prop :=
  (1 - 4 * X) * (1 - 8 * X - 32 * X ^ 2) *
    (PowerSeries.mk fun n => (hardinA233175Count n : ℤ)) =
      X * (3 - 28 * X - 16 * X ^ 2 + 224 * X ^ 3)
