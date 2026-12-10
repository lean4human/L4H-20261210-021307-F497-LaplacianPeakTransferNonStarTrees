import Mathlib

open Matrix Finset
open scoped Classical Matrix.Norms.L2Operator

/-- The orthogonal projection onto the eigenspace for the real eigenvalue `theta`. -/
noncomputable def LaplacianPeakTransferTreesTarget.lapIdempotent {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (theta : ℝ) :
    Matrix (Fin n) (Fin n) ℝ := by
  classical
  let hL := G.isHermitian_lapMatrix ℝ
  exact ∑ i with hL.eigenvalues i = theta,
    vecMulVec ⇑(hL.eigenvectorBasis i) ⇑(hL.eigenvectorBasis i)

/-- The spectral bound for the amplitude from `u` to `v`. -/
noncomputable def LaplacianPeakTransferTreesTarget.boundingEntry {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (v u : Fin n) : ℝ := by
  classical
  let hL := G.isHermitian_lapMatrix ℝ
  exact ∑ theta ∈ univ.image hL.eigenvalues,
    |LaplacianPeakTransferTreesTarget.lapIdempotent G theta v u|

/-- The transition matrix at real time `tau`. -/
noncomputable def LaplacianPeakTransferTreesTarget.lapPropagator {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (tau : ℝ) :
    Matrix (Fin n) (Fin n) ℂ :=
  NormedSpace.exp (((tau : ℂ) * Complex.I) • (G.lapMatrix ℝ).map (algebraMap ℝ ℂ))

def LaplacianPeakTransferTreesTarget.peakTransfer {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (u v : Fin n) : Prop :=
  u ≠ v ∧ ∃ tau : ℝ,
    ‖LaplacianPeakTransferTreesTarget.lapPropagator G tau v u‖ =
      LaplacianPeakTransferTreesTarget.boundingEntry G v u

/-- Open Problem 7.1 on the existence of arbitrarily large non-star trees with peak transfer. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, ∃ n ≥ N, ∃ T : SimpleGraph (Fin n),
    T.IsTree ∧ (∀ m : ℕ, IsEmpty (T ≃g completeBipartiteGraph (Fin 1) (Fin m))) ∧
      ∃ u v, LaplacianPeakTransferTreesTarget.peakTransfer T u v
