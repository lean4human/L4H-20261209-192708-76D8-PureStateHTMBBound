import Mathlib

open Matrix
open scoped BigOperators InnerProductSpace ComplexOrder

/-- The density matrix of a unit vector preparation. -/
noncomputable def PureStateHTMB.projector {d : ℕ} (v : EuclideanSpace ℂ (Fin d)) :
    Matrix (Fin d) (Fin d) ℂ :=
  Matrix.vecMulVec (fun i => v i) (fun i => star (v i))

/-- The average probability of correctly guessing one of the two trits. -/
noncomputable def PureStateHTMB.value {d : ℕ}
    (ψ : ZMod 3 × ZMod 3 → EuclideanSpace ℂ (Fin d))
    (m n : ZMod 3 → Matrix (Fin d) (Fin d) ℂ) : ℝ :=
  (1 / 18) * ∑ x, ((PureStateHTMB.projector (ψ x) * m x.1).trace.re +
    (PureStateHTMB.projector (ψ x) * n x.2).trace.re)

/-- Tavakoli et al., arXiv:2010.04751v3, Section IV.B and Eq. (33). -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (ψ : ZMod 3 × ZMod 3 → EuclideanSpace ℂ (Fin d))
    (m n : ZMod 3 → Matrix (Fin d) (Fin d) ℂ),
    (∀ x, ‖ψ x‖ = 1) →
    ((∀ b, (m b).PosSemidef) ∧ ∑ b, m b = 1) →
    ((∀ b, (n b).PosSemidef) ∧ ∑ b, n b = 1) →
    (∀ a ∈ ({1, 2} : Finset (ZMod 3)), ∀ k : ZMod 3,
      ∑ x ∈ Finset.univ.filter (fun x : ZMod 3 × ZMod 3 => x.1 + a * x.2 = k),
        PureStateHTMB.projector (ψ x) =
      ∑ x ∈ Finset.univ.filter (fun x : ZMod 3 × ZMod 3 => x.1 + a * x.2 = 0),
        PureStateHTMB.projector (ψ x)) →
    PureStateHTMB.value ψ m n ≤ 2 / 3
