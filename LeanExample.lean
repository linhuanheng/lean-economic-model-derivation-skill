module

public import Mathlib.Tactic

set_option linter.style.header false

/-!
# Monopoly profit maximization

A small, complete formal proof illustrating the Lean workflow in `SKILL.md`.
-/

namespace MonopolyExample

public def profit (a b c q : ℝ) : ℝ := (a - c) * q - b * q ^ 2

public theorem profit_max_of_foc (a b c qstar q : ℝ)
    (hb : 0 < b) (hFOC : 2 * b * qstar = a - c) :
    profit a b c q ≤ profit a b c qstar := by
  have hdiff : profit a b c qstar - profit a b c q = b * (q - qstar) ^ 2 := by
    unfold profit
    rw [← hFOC]
    ring
  have hsquare : 0 ≤ b * (q - qstar) ^ 2 :=
    mul_nonneg (le_of_lt hb) (sq_nonneg _)
  linarith

public theorem qstar_nonneg (a b c : ℝ) (hb : 0 < b) (hac : c < a) :
    0 ≤ (a - c) / (2 * b) := by
  have hnum : 0 < a - c := sub_pos.mpr hac
  positivity

public theorem monopoly_interior (a b c q : ℝ)
    (hb : 0 < b) :
    profit a b c q ≤ profit a b c ((a - c) / (2 * b)) := by
  have hb0 : b ≠ 0 := ne_of_gt hb
  have hFOC : 2 * b * ((a - c) / (2 * b)) = a - c := by
    field_simp
  exact profit_max_of_foc a b c ((a - c) / (2 * b)) q hb hFOC

public theorem monopoly_boundary (a b c q : ℝ)
    (hb : 0 < b) (hac : a ≤ c) (hq : 0 ≤ q) :
    profit a b c q ≤ profit a b c 0 := by
  have hlinear : (a - c) * q ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hac) hq
  have hquadratic : 0 ≤ b * q ^ 2 :=
    mul_nonneg (le_of_lt hb) (sq_nonneg _)
  unfold profit
  norm_num
  linarith

#print axioms profit_max_of_foc
#print axioms qstar_nonneg
#print axioms monopoly_interior
#print axioms monopoly_boundary

end MonopolyExample
