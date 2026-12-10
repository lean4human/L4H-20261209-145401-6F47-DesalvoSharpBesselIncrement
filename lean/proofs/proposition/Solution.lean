-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Analytic.Bessel.SharpSteinIncrement

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  have settled := D5.Analytic.Bessel.SharpSteinIncrement.result
  unfold D5.Analytic.Bessel.SharpSteinIncrement.claim at settled
  refine ⟨?_, settled.2⟩
  intro k ν hν
  have atIndex := (settled.1 k ν hν).1
  constructor
  · refine ⟨1, by decide, ?_⟩
    exact ((atIndex 1 (by decide)).2.2.mpr rfl).symm
  · rintro _ ⟨j, hj, rfl⟩
    exact (atIndex j hj).2.1
