import Mathlib

def wishpool_target_prop : Prop :=
  let embed := fun p : ℤ × ℤ => ((p.1 : ℝ), (p.2 : ℝ))
  let region := fun p q r : ℤ × ℤ =>
    convexHull ℝ ({embed p, embed q, embed r} : Set (ℝ × ℝ))
  let inside := fun p q r : ℤ × ℤ => embed ⁻¹' interior (region p q r)
  let realizes := fun (n k : ℕ) (p q r : ℤ × ℤ) =>
    (q.1 - p.1) * (r.2 - p.2) - (q.2 - p.2) * (r.1 - p.1) ≠ 0 ∧
    (embed ⁻¹' frontier (region p q r)).ncard = n ∧
    (inside p q r).ncard = k
  let firstMoment := fun t : ℕ => t * (t - 1) / 2
  let secondMoment := fun t : ℕ => t * (t - 1) * (2 * t - 1) / 6
  let passesMomentTest := fun (k d h a : ℕ) =>
    let rows := Finset.Ico 1 h
    let start := fun y : ℕ => a * y / h + 1
    let stop := fun y : ℕ => (d * (h - y) + a * y + h - 1) / h
    let rowSize := fun y : ℕ => (stop y : ℤ) - (start y : ℤ)
    let rowX := fun y : ℕ => (firstMoment (stop y) : ℤ) - (firstMoment (start y) : ℤ)
    let rowXX := fun y : ℕ => (secondMoment (stop y) : ℤ) - (secondMoment (start y) : ℤ)
    let sx := rows.sum rowX
    let sy := rows.sum (fun y => (y : ℤ) * rowSize y)
    let sxx := rows.sum rowXX
    let sxy := rows.sum (fun y => (y : ℤ) * rowX y)
    let syy := rows.sum (fun y => (y : ℤ) ^ 2 * rowSize y)
    decide (((k : ℤ) * sxx - sx ^ 2) * ((k : ℤ) * syy - sy ^ 2) =
      ((k : ℤ) * sxy - sx * sy) ^ 2)
  ∀ n k : ℕ, 0 < k →
    let doubleArea := 2 * k + n - 2
    let count := fun (test : ℕ → ℕ → ℕ → Bool) =>
      (Nat.divisors doubleArea).sum (fun d =>
        let h := doubleArea / d
        (Finset.range h).sum (fun a =>
          if decide (d + Nat.gcd a h + Nat.gcd (max a d - min a d) h = n) &&
            test d h a then 1 else 0))
    ((∃ p q r : ℤ × ℤ, realizes n k p q r) ∧
      (∀ p q r : ℤ × ℤ, realizes n k p q r → Collinear ℝ (embed '' inside p q r))) ↔
      3 ≤ n ∧ 0 < count (fun _ _ _ => true) ∧
        count (fun d h a => Bool.not (passesMomentTest k d h a)) = 0
