import Mathlib

def wishpool_target_prop : Prop :=
  let frac (x : ℝ) : ℝ := x - (⌊x⌋ : ℝ)
  -- Entry zero indexes the fractional remainder before the first reciprocal.
  let remainder (α : ℝ) (n : ℕ) : ℝ :=
    Nat.rec α (fun _ x => frac (1 / x)) n
  let digit (α : ℝ) (n : ℕ) : ℕ :=
    Int.toNat ⌊1 / remainder α n⌋
  -- The pair at index n is (q_{n-1}, q_n), starting with (0, 1).
  let denom (α : ℝ) (n : ℕ) : ℕ :=
    (Nat.rec ((0, 1) : ℕ × ℕ)
      (fun k (q : ℕ × ℕ) => (q.2, digit α k * q.2 + q.1)) n).2
  let letter (α : ℝ) (i : ℕ) : Bool :=
    decide (1 - α ≤ frac (((i + 1 : ℕ) : ℝ) * α))
  let mapLength (α : ℝ) (d : ℕ) : ℕ∞ :=
    ⨆ (i : ℕ) (c : Bool) (ℓ : ℕ)
      (_ : 0 < ℓ ∧ ∀ k < ℓ, letter α (i + k * d) = c), (ℓ : ℕ∞)
  let stepDistance (α : ℝ) (d : ℕ) : ℝ :=
    let x := frac ((d : ℝ) * α)
    min x (1 - x)
  ∀ α : ℝ, Irrational α → 0 < α → α < 1 / 2 →
    (∃ r p : ℕ, 0 < p ∧ ∀ k : ℕ, r ≤ k → digit α (k + p) = digit α k) →
    ∀ y : ℕ, 0 < y →
      ∃ N : ℕ,
        0 < N ∧
        stepDistance α (denom α N) ≤ α / (y : ℝ) ∧
        (∀ m : ℕ, 0 < m → m < N → α / (y : ℝ) < stepDistance α (denom α m)) ∧
        (y = 1 → N = 1) ∧
        (∀ k : ℕ, denom α k < y → y ≤ denom α (k + 1) → N = k + 1) ∧
        (∀ n : ℕ, N ≤ n →
          mapLength α (y * denom α n) =
            ((Int.toNat ⌈(1 - α) / ((y : ℝ) * α ^ (n + 1))⌉ : ℕ) : ℕ∞))
