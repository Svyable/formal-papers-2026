/-
Copyright (c) 2026 Sven Hardy Benson. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sven Hardy Benson (AI-assisted formalization)
-/
module

public import Mathlib.Data.Nat.Sqrt
import Mathlib.Tactic

/-!
# Three disjoint blocks of five consecutive integers: the least endpoint

Source: Sven Hardy Benson, Postprint PP-0015 v1.0 (2026-12-08), MIT license.
Pinned source tree: `Svyable/postprint` at commit
`df78849fb9b7f605940bbf983a0ad7718ee27b60`, path `docs/papers/three-five-blocks`.

The finite classification uses ordinary kernel reduction. No conjecture or
additional axioms are assumed.
-/

namespace Papers.postprint_pp_0015

public section

/-- Product of five consecutive integers starting at `a`. -/
@[expose] def block (a : ℕ) : ℕ :=
  a * (a + 1) * (a + 2) * (a + 3) * (a + 4)

/-- Product of three blocks. -/
@[expose] def product (a b c : ℕ) : ℕ := block a * block b * block c

/-- First square witness. -/
theorem first_witness : (1247500800 : ℕ) ^ 2 = product 4 13 48 := by
  decide

/-- Second square witness. -/
theorem second_witness : (1871251200 : ℕ) ^ 2 = product 5 13 48 := by
  decide

end

-- The row predicate separates the finite computation into bounded declarations.
private def row (a : ℕ) : Prop :=
  ∀ b c : Fin 49, 1 ≤ a → a + 5 ≤ b.val → b.val + 5 ≤ c.val →
    (Nat.sqrt (product a b.val c.val)) ^ 2 = product a b.val c.val →
      (a = 4 ∨ a = 5) ∧ b.val = 13 ∧ c.val = 48

private theorem row_0 : row 0 := by
  unfold row
  decide +kernel

private theorem row_1 : row 1 := by
  unfold row
  decide +kernel

private theorem row_2 : row 2 := by
  unfold row
  decide +kernel

private theorem row_3 : row 3 := by
  unfold row
  decide +kernel

private theorem row_4 : row 4 := by
  unfold row
  decide +kernel

private theorem row_5 : row 5 := by
  unfold row
  decide +kernel

private theorem row_6 : row 6 := by
  unfold row
  decide +kernel

private theorem row_7 : row 7 := by
  unfold row
  decide +kernel

private theorem row_8 : row 8 := by
  unfold row
  decide +kernel

private theorem row_9 : row 9 := by
  unfold row
  decide +kernel

private theorem row_10 : row 10 := by
  unfold row
  decide +kernel

private theorem row_11 : row 11 := by
  unfold row
  decide +kernel

private theorem row_12 : row 12 := by
  unfold row
  decide +kernel

private theorem row_13 : row 13 := by
  unfold row
  decide +kernel

private theorem row_14 : row 14 := by
  unfold row
  decide +kernel

private theorem row_15 : row 15 := by
  unfold row
  decide +kernel

private theorem row_16 : row 16 := by
  unfold row
  decide +kernel

private theorem row_17 : row 17 := by
  unfold row
  decide +kernel

private theorem row_18 : row 18 := by
  unfold row
  decide +kernel

private theorem row_19 : row 19 := by
  unfold row
  decide +kernel

private theorem row_20 : row 20 := by
  unfold row
  decide +kernel

private theorem row_21 : row 21 := by
  unfold row
  decide +kernel

private theorem row_22 : row 22 := by
  unfold row
  decide +kernel

private theorem row_23 : row 23 := by
  unfold row
  decide +kernel

private theorem row_24 : row 24 := by
  unfold row
  decide +kernel

private theorem row_25 : row 25 := by
  unfold row
  decide +kernel

private theorem row_26 : row 26 := by
  unfold row
  decide +kernel

private theorem row_27 : row 27 := by
  unfold row
  decide +kernel

private theorem row_28 : row 28 := by
  unfold row
  decide +kernel

private theorem row_29 : row 29 := by
  unfold row
  decide +kernel

private theorem row_30 : row 30 := by
  unfold row
  decide +kernel

private theorem row_31 : row 31 := by
  unfold row
  decide +kernel

private theorem row_32 : row 32 := by
  unfold row
  decide +kernel

private theorem row_33 : row 33 := by
  unfold row
  decide +kernel

private theorem row_34 : row 34 := by
  unfold row
  decide +kernel

private theorem row_35 : row 35 := by
  unfold row
  decide +kernel

private theorem row_36 : row 36 := by
  unfold row
  decide +kernel

private theorem row_37 : row 37 := by
  unfold row
  decide +kernel

private theorem row_38 : row 38 := by
  unfold row
  decide +kernel

private theorem row_39 : row 39 := by
  unfold row
  decide +kernel

private theorem row_40 : row 40 := by
  unfold row
  decide +kernel

private theorem row_41 : row 41 := by
  unfold row
  decide +kernel

private theorem row_42 : row 42 := by
  unfold row
  decide +kernel

private theorem row_43 : row 43 := by
  unfold row
  decide +kernel

private theorem row_44 : row 44 := by
  unfold row
  decide +kernel

private theorem row_45 : row 45 := by
  unfold row
  decide +kernel

private theorem row_46 : row 46 := by
  unfold row
  decide +kernel

private theorem row_47 : row 47 := by
  unfold row
  decide +kernel

private theorem row_48 : row 48 := by
  unfold row
  decide +kernel

private theorem finite_classification (a : Fin 49) : row a.val := by
  fin_cases a
  · exact row_0
  · exact row_1
  · exact row_2
  · exact row_3
  · exact row_4
  · exact row_5
  · exact row_6
  · exact row_7
  · exact row_8
  · exact row_9
  · exact row_10
  · exact row_11
  · exact row_12
  · exact row_13
  · exact row_14
  · exact row_15
  · exact row_16
  · exact row_17
  · exact row_18
  · exact row_19
  · exact row_20
  · exact row_21
  · exact row_22
  · exact row_23
  · exact row_24
  · exact row_25
  · exact row_26
  · exact row_27
  · exact row_28
  · exact row_29
  · exact row_30
  · exact row_31
  · exact row_32
  · exact row_33
  · exact row_34
  · exact row_35
  · exact row_36
  · exact row_37
  · exact row_38
  · exact row_39
  · exact row_40
  · exact row_41
  · exact row_42
  · exact row_43
  · exact row_44
  · exact row_45
  · exact row_46
  · exact row_47
  · exact row_48

public section

/-- Source Theorem 1: exact classification for three disjoint positive
five-element blocks ending at most at 52. -/
theorem classify (a b c : ℕ) (ha : 1 ≤ a) (hab : a + 5 ≤ b)
    (hbc : b + 5 ≤ c) (hc : c + 4 ≤ 52) :
    (∃ x : ℕ, x ^ 2 = product a b c) ↔
      (a = 4 ∨ a = 5) ∧ b = 13 ∧ c = 48 := by
  constructor
  · intro h
    have hs := (Nat.exists_mul_self' (product a b c)).mp h
    have hrow := finite_classification (⟨a, by omega⟩ : Fin 49)
    exact hrow (⟨b, by omega⟩ : Fin 49) (⟨c, by omega⟩ : Fin 49)
      ha hab hbc hs
  · rintro ⟨ha', rfl, rfl⟩
    rcases ha' with rfl | rfl
    · exact ⟨1247500800, first_witness⟩
    · exact ⟨1871251200, second_witness⟩

/-- Every square product satisfying the disjointness and positivity conditions
has largest endpoint at least 52. -/
theorem endpoint_lower_bound (a b c x : ℕ) (ha : 1 ≤ a)
    (hab : a + 5 ≤ b) (hbc : b + 5 ≤ c)
    (hx : x ^ 2 = product a b c) : 52 ≤ c + 4 := by
  by_contra h
  have hle : c + 4 ≤ 52 := by omega
  obtain ⟨_, _, hc⟩ := (classify a b c ha hab hbc hle).mp ⟨x, hx⟩
  omega

/-- Non-vacuity and sharpness of the endpoint bound. -/
theorem endpoint_attained :
    ∃ a b c x : ℕ, 1 ≤ a ∧ a + 5 ≤ b ∧ b + 5 ≤ c ∧
      c + 4 = 52 ∧ x ^ 2 = product a b c := by
  exact ⟨4, 13, 48, 1247500800, by decide, by decide, by decide, by decide, first_witness⟩

end

end Papers.postprint_pp_0015
