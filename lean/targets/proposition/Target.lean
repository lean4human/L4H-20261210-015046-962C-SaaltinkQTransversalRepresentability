import Mathlib

open Module

/-- The basis avoidance condition from Definition 14. -/
def saaltinkIsPartialQTransversal {F : Type} [Field F] {m k : ℕ}
    (X : Fin k → Submodule F (Fin m → F)) (T : Submodule F (Fin m → F)) : Prop :=
  ∀ s : Finset (Fin m → F), LinearIndependent F (fun b : s => (b : Fin m → F)) →
    Submodule.span F (s : Set (Fin m → F)) = T →
      ∃ f : s → Fin k, Function.Injective f ∧ ∀ b : s, (b : Fin m → F) ∉ X (f b)

open Classical in
/-- The largest dimension of a partial q-transversal contained in U. -/
noncomputable def saaltinkQTransversalRank {F : Type} [Field F] {m k : ℕ}
    (X : Fin k → Submodule F (Fin m → F)) (U : Submodule F (Fin m → F)) : ℕ :=
  sSup {d | ∃ T : Submodule F (Fin m → F),
    T ≤ U ∧ saaltinkIsPartialQTransversal X T ∧ finrank F T = d}

/-- The rank of G times the transpose of a basis matrix for U. -/
noncomputable def saaltinkRepresentedRank {F K : Type} [Field F] [Field K] [Algebra F K]
    {r m : ℕ} (G : Matrix (Fin r) (Fin m) K) (U : Submodule F (Fin m → F)) : ℕ :=
  (G * Matrix.of fun (j : Fin m) (i : Fin (finrank F U)) =>
    algebraMap F K ((Module.finBasis F U i : Fin m → F) j)).rank

/-- Saaltink's Conjecture 3 on representability of q-transversal matroids. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [Fintype F] (m k : ℕ) (X : Fin k → Submodule F (Fin m → F)),
    ∃ (K : Type) (_ : Field K) (_ : Algebra F K) (r : ℕ) (G : Matrix (Fin r) (Fin m) K),
      ∀ U : Submodule F (Fin m → F),
        saaltinkRepresentedRank G U = saaltinkQTransversalRank X U
