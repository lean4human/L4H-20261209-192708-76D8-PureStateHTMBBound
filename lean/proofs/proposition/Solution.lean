-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Contextuality.PureStateHTMBBound

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, PureStateHTMB.value, PureStateHTMB.projector,
    D5.S3.Quantum.Contextuality.PureStateHTMBBound.claim,
    D5.S3.Quantum.Contextuality.PureStateHTMBBound.htmbValue,
    D5.S3.Quantum.QuantumChannels.EntanglementBreakingOverlapPurity.projector]
    using D5.S3.Quantum.Contextuality.PureStateHTMBBound.result
