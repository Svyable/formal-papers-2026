/-
Ported from the attributed PP-0017 proof snapshot (Apache-2.0).
Released under Apache 2.0 license as described in the file LICENSE.
Source: Erdos514/Defs.lean at 0d58a3b0aab64b7a2d2e9361a62b24fe40f93e5b.
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# Definitions for Erdős Problem 514

The four definitions below are copied with unchanged bodies from
FormalConjectures/ErdosProblems/514.lean, as submitted in
google-deepmind/formal-conjectures#8514 (Apache-2.0, The Formal Conjectures Authors).
Ported via the supplied Palomar project.
-/

public section

open Filter

namespace Papers.postprint_pp_0017.Erdos514

/-- A continuous path escaping to infinity. -/
@[expose] def IsPathToInfinity (γ : ℝ → ℂ) : Prop :=
  Continuous γ ∧ Tendsto (fun t ↦ ‖γ t‖) atTop atTop

/-- Maximum modulus on the circle of radius r. -/
@[expose] noncomputable def maxModulus (f : ℂ → ℂ) (r : ℝ) : ℝ :=
  ⨆ z : {z : ℂ // ‖z‖ = r}, ‖f z‖

/-- Infinite order, expressed by arbitrarily large maximum-modulus values. -/
@[expose] def IsOfInfiniteOrder (f : ℂ → ℂ) : Prop :=
  ∀ C : ℝ, ∃ᶠ r in atTop, Real.exp (r ^ C) < maxModulus f r

/-- Finite order along each escaping path on which the modulus tends to infinity. -/
@[expose] def HasFiniteOrderOnAsymptoticPaths (f : ℂ → ℂ) : Prop :=
  ∀ γ, IsPathToInfinity γ → Tendsto (fun t ↦ ‖f (γ t)‖) atTop atTop →
    ∃ C : ℝ, ∀ᶠ t in atTop, ‖f (γ t)‖ ≤ Real.exp (‖γ t‖ ^ C)

end Papers.postprint_pp_0017.Erdos514
