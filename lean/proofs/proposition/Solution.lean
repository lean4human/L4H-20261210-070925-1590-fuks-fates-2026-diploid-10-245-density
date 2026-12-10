-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.StatisticalMechanics.CellularAutomata.Diploid10245Density

theorem wishpool_solution : wishpool_target_prop := by
  intro lam hlam
  have upstream := D5.S3.StatisticalMechanics.CellularAutomata.Diploid10245Density.result
  unfold D5.S3.StatisticalMechanics.CellularAutomata.Diploid10245Density.claim at upstream
  exact (upstream lam hlam).2.2
