/- A144743 partial results by @AlphaBetaGammaChi with Codex.
Standalone Lean 4.33.1. When importing the original statement, omit the duplicate definition of a.
These necessary conditions do not settle the conjecture. -/
namespace OMA.S_oeis_a144743

/-- The sequence A144743: `a 0 = 3` and `a (n + 1) = a n ^ 2 - a n - 1`. -/
def a : Nat → Int
  | 0 => 3
  | n + 1 => a n ^ 2 - a n - 1

private theorem sq7 (x : Int) : x^2 % 7 = (x%7)^2 % 7 := by
  simp only [Int.pow_succ, Int.pow_zero, Int.one_mul]
  exact Int.mul_emod _ _ _

theorem stableSeven (n : Nat) : a (n+1) % 7 = 5 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [a, Int.sub_emod, Int.sub_emod (a (n+1)^2), sq7, ih]
    decide

theorem sieveSeven (n : Nat) (c s : Int)
    (h : s^2 = (a (n+1)^2-1)*(c^2-1)+1) :
    c % 7 = 1 ∨ c % 7 = 3 ∨ c % 7 = 4 ∨ c % 7 = 6 := by
  have he := congrArg (fun x : Int => x % 7) h
  change s^2 % 7 = ((a (n+1)^2-1)*(c^2-1)+1) % 7 at he
  rw [sq7, Int.add_emod, Int.mul_emod, Int.sub_emod, Int.sub_emod (c^2),
    sq7 (a (n+1)), sq7 c, stableSeven] at he
  have key : ∀ x y : Fin 7, ((x.val : Int)^2 % 7 =
      (((5^2 % 7 - 1 % 7) % 7 * (((y.val : Int)^2 % 7 - 1 % 7) % 7)) % 7 + 1 % 7) % 7) →
      y.val = 1 ∨ y.val = 3 ∨ y.val = 4 ∨ y.val = 6 := by decide
  have r := key ⟨(s%7).toNat, by omega⟩ ⟨(c%7).toNat, by omega⟩ (by
    simp only [Int.toNat_of_nonneg (Int.emod_nonneg s (by decide : (7:Int) ≠ 0)), Int.toNat_of_nonneg (Int.emod_nonneg c (by decide : (7:Int) ≠ 0))]
    exact he)
  dsimp at r
  omega
private theorem sq13 (x : Int) : x^2 % 13 = (x%13)^2 % 13 := by
  simp only [Int.pow_succ, Int.pow_zero, Int.one_mul]
  exact Int.mul_emod _ _ _


theorem cycle13 (n : Nat) : a n % 13 = 3 ∨ a n % 13 = 5 ∨ a n % 13 = 6 := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [a, Int.sub_emod, Int.sub_emod (a n^2), sq13]
    rcases ih with h|h|h <;> rw [h] <;> decide

set_option maxHeartbeats 600000 in
theorem sieve13_3 (n : Nat) (c s : Int)
    (ha : a n % 13 = 3) (h : s^2 = (a n^2-1)*(c^2-1)+1) :
    c % 13 = 1 ∨ c % 13 = 2 ∨ c % 13 = 3 ∨ c % 13 = 4 ∨ c % 13 = 9 ∨ c % 13 = 10 ∨ c % 13 = 11 ∨ c % 13 = 12 := by
  have he := congrArg (fun x : Int => x % 13) h
  change s^2 % 13 = ((a n^2-1)*(c^2-1)+1) % 13 at he
  rw [sq13, Int.add_emod, Int.mul_emod, Int.sub_emod, Int.sub_emod (c^2),
    sq13 (a n), sq13 c, ha] at he
  have key : ∀ x y : Fin 13, ((x.val : Int)^2 % 13 =
      (((3^2 % 13 - 1 % 13) % 13 * (((y.val : Int)^2 % 13 - 1 % 13) % 13)) % 13 + 1 % 13) % 13) →
      y.val = 1 ∨ y.val = 2 ∨ y.val = 3 ∨ y.val = 4 ∨ y.val = 9 ∨ y.val = 10 ∨ y.val = 11 ∨ y.val = 12 := by decide
  have r := key ⟨(s%13).toNat, by omega⟩ ⟨(c%13).toNat, by omega⟩ (by
    simp only [Int.toNat_of_nonneg (Int.emod_nonneg s (by decide : (13:Int) ≠ 0)), Int.toNat_of_nonneg (Int.emod_nonneg c (by decide : (13:Int) ≠ 0))]
    exact he)
  dsimp at r
  omega

set_option maxHeartbeats 600000 in
theorem sieve13_5 (n : Nat) (c s : Int)
    (ha : a n % 13 = 5) (h : s^2 = (a n^2-1)*(c^2-1)+1) :
    c % 13 = 0 ∨ c % 13 = 1 ∨ c % 13 = 4 ∨ c % 13 = 6 ∨ c % 13 = 7 ∨ c % 13 = 9 ∨ c % 13 = 12 := by
  have he := congrArg (fun x : Int => x % 13) h
  change s^2 % 13 = ((a n^2-1)*(c^2-1)+1) % 13 at he
  rw [sq13, Int.add_emod, Int.mul_emod, Int.sub_emod, Int.sub_emod (c^2),
    sq13 (a n), sq13 c, ha] at he
  have key : ∀ x y : Fin 13, ((x.val : Int)^2 % 13 =
      (((5^2 % 13 - 1 % 13) % 13 * (((y.val : Int)^2 % 13 - 1 % 13) % 13)) % 13 + 1 % 13) % 13) →
      y.val = 0 ∨ y.val = 1 ∨ y.val = 4 ∨ y.val = 6 ∨ y.val = 7 ∨ y.val = 9 ∨ y.val = 12 := by decide
  have r := key ⟨(s%13).toNat, by omega⟩ ⟨(c%13).toNat, by omega⟩ (by
    simp only [Int.toNat_of_nonneg (Int.emod_nonneg s (by decide : (13:Int) ≠ 0)), Int.toNat_of_nonneg (Int.emod_nonneg c (by decide : (13:Int) ≠ 0))]
    exact he)
  dsimp at r
  omega

set_option maxHeartbeats 600000 in
theorem sieve13_6 (n : Nat) (c s : Int)
    (ha : a n % 13 = 6) (h : s^2 = (a n^2-1)*(c^2-1)+1) :
    c % 13 = 1 ∨ c % 13 = 5 ∨ c % 13 = 6 ∨ c % 13 = 7 ∨ c % 13 = 8 ∨ c % 13 = 12 := by
  have he := congrArg (fun x : Int => x % 13) h
  change s^2 % 13 = ((a n^2-1)*(c^2-1)+1) % 13 at he
  rw [sq13, Int.add_emod, Int.mul_emod, Int.sub_emod, Int.sub_emod (c^2),
    sq13 (a n), sq13 c, ha] at he
  have key : ∀ x y : Fin 13, ((x.val : Int)^2 % 13 =
      (((6^2 % 13 - 1 % 13) % 13 * (((y.val : Int)^2 % 13 - 1 % 13) % 13)) % 13 + 1 % 13) % 13) →
      y.val = 1 ∨ y.val = 5 ∨ y.val = 6 ∨ y.val = 7 ∨ y.val = 8 ∨ y.val = 12 := by decide
  have r := key ⟨(s%13).toNat, by omega⟩ ⟨(c%13).toNat, by omega⟩ (by
    simp only [Int.toNat_of_nonneg (Int.emod_nonneg s (by decide : (13:Int) ≠ 0)), Int.toNat_of_nonneg (Int.emod_nonneg c (by decide : (13:Int) ≠ 0))]
    exact he)
  dsimp at r
  omega

/-- Two positive-index terms cannot form a solution, even without a size bound. -/
theorem noPairOfTerms (m n : Nat) :
    ¬ ∃ s : Int, s^2 = (a (n+1)^2-1)*(a (m+1)^2-1)+1 := by
  intro hex
  obtain ⟨s, h⟩ := hex
  have hc := sieveSeven n (a (m+1)) s h
  rw [stableSeven] at hc
  omega

end OMA.S_oeis_a144743
