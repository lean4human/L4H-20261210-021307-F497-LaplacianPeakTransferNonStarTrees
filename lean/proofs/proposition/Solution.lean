-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Dynamics.LaplacianPeakTransferTrees

open D5.S3.Quantum.Dynamics in
theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, LaplacianPeakTransferTrees.claim,
    LaplacianPeakTransferTreesTarget.peakTransfer, LaplacianPeakTransferTrees.PeakTransfer,
    LaplacianPeakTransferTreesTarget.lapPropagator, LaplacianPeakTransferTrees.lapPropagator,
    LaplacianPeakTransferTreesTarget.boundingEntry, LaplacianPeakTransferTrees.boundingEntry,
    LaplacianPeakTransferTreesTarget.lapIdempotent, LaplacianPeakTransferTrees.lapIdempotent,
    RationalWeightPathTransfer.hamiltonianPropagator_neg] using LaplacianPeakTransferTrees.result
