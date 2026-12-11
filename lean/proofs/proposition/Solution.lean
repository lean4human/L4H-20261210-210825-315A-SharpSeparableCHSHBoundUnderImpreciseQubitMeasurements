-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.QuantumBounds.ImpreciseCHSHSeparableOptimum

-- Trureturing revision 5f1bb01d92f79c036c93b564d2a7931573620ef4.
-- Upstream result statement SHA-256:
-- 5cdc26dc072c30ffc378911c3a80b29268d2b2b25f493b9d1b74223bbea79334
theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop,
    D5.S3.QuantumBounds.ImpreciseCHSHSeparableOptimum.claim,
    D5.S3.QuantumBounds.ImpreciseCHSHSeparableOptimum.Admissible,
    D5.S3.QuantumBounds.ImpreciseCHSHSeparableOptimum.separableValue,
    D5.S3.QuantumBounds.ImpreciseCHSHSeparableOptimum.witness,
    D5.S3.QuantumBounds.NonlocalityDepthQuantumBound.IsBinaryObservable,
    D5.S3.Quantum.Entanglement.Witness.WernerTesterIncompleteness.Separable,
    D5.S3.Quantum.FiniteDimensional.qubitX,
    D5.S3.Quantum.FiniteDimensional.qubitZ] using
    D5.S3.QuantumBounds.ImpreciseCHSHSeparableOptimum.result
