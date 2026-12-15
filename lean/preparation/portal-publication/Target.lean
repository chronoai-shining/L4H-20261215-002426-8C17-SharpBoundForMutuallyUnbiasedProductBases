import Mathlib

def muProductPrimePower (dimension : ℕ) : Prop :=
  ∃ (prime exponent : ℕ), Nat.Prime prime ∧ 1 ≤ exponent ∧ dimension = prime ^ exponent

def muProductInner {n : ℕ} {dims : Fin n → ℕ}
    (left right : ((r : Fin n) → Fin (dims r)) → ℂ) : ℂ :=
  Finset.univ.sum (fun coordinate => star (left coordinate) * right coordinate)

def muProductHasBases {n : ℕ} (dims : Fin n → ℕ) (count : ℕ) : Prop :=
  ∃ bases : Fin count → ((r : Fin n) → Fin (dims r)) →
      ((r : Fin n) → Fin (dims r)) → ℂ,
    (∀ (b : Fin count) (i j : (r : Fin n) → Fin (dims r)),
      muProductInner (dims := dims) (bases b i) (bases b j) = (if i = j then (1 : ℂ) else 0)) ∧
    (∀ (b : Fin count) (i : (r : Fin n) → Fin (dims r)),
      ∃ factors : (r : Fin n) → Fin (dims r) → ℂ,
        (∀ r : Fin n, Finset.univ.sum (fun j : Fin (dims r) =>
          Complex.normSq (factors r j)) = 1) ∧
        ∀ coordinate : (r : Fin n) → Fin (dims r),
          bases b i coordinate = Finset.univ.prod (fun r : Fin n => factors r (coordinate r))) ∧
    (∀ (b c : Fin count), b ≠ c → ∀ (i j : (r : Fin n) → Fin (dims r)),
      Complex.normSq (muProductInner (dims := dims) (bases b i) (bases c j)) =
        (1 : ℝ) / ((Finset.univ.prod dims : ℕ) : ℝ))

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (dims : Fin n → ℕ) (smallest : Fin n),
    2 ≤ n →
    (∀ r : Fin n, 2 ≤ dims r) →
    (∀ r : Fin n, dims smallest ≤ dims r) →
    ¬ muProductPrimePower (Finset.univ.prod dims) →
    (∀ count : ℕ, muProductHasBases dims count → count ≤ dims smallest + 1) ∧
    ((∀ r : Fin n, muProductPrimePower (dims r)) →
      muProductHasBases dims (dims smallest + 1))
