-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Periodic.IntegralEgfTotientPeriod

open scoped PowerSeries.WithPiTopology
open D5.S1.Recurrence.Periodic.IntegralEgfTotientPeriod (a generating_equation bala_conjecture_a305550)

private theorem oeisA305550_eq (n : ℕ) : oeisA305550 n = a n := by
  rw [oeisA305550, ← generating_equation, PowerSeries.coeff_mk]
  have hfac : (n.factorial : ℚ) ≠ 0 := by
    exact_mod_cast n.factorial_ne_zero
  have hscale : (n.factorial : ℚ) * ((a n : ℚ) / (n.factorial : ℚ)) = (a n : ℚ) := by
    field_simp [hfac] <;> ring
  rw [hscale, Rat.num_intCast]

theorem wishpool_solution : wishpool_target_prop := by
  intro m hm
  refine ⟨m, ?_⟩
  intro n hn
  simpa only [oeisA305550_eq] using bala_conjecture_a305550 m n hm hn
