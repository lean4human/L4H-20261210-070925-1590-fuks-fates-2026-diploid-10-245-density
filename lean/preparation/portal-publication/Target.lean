import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Topology.Instances.Real.Lemmas

open scoped BigOperators Topology
open Filter

/-!
The transition kernel is from Fukś and Fatès, arXiv:2607.01917v1, §§2 and 3.2.
The finite block definitions follow TrureTuring revision 1161e97e2525bf5f234321685d4420c8c52f30a4.
The target is the density limit asked for in §5.
-/

def FuksFatesDiploid10245.rule10 (x _y z : Bool) : Bool := (!x) && z

def FuksFatesDiploid10245.rule245 (x y z : Bool) : Bool :=
  !(FuksFatesDiploid10245.rule10 x y z)

noncomputable def FuksFatesDiploid10245.p (lam : ℝ) (x y z : Bool) : ℝ :=
  (1 - lam) * ((Bool.toNat (FuksFatesDiploid10245.rule10 x y z) : ℕ) : ℝ) +
    lam * ((Bool.toNat (FuksFatesDiploid10245.rule245 x y z) : ℕ) : ℝ)

noncomputable def FuksFatesDiploid10245.w (lam : ℝ) (b x y z : Bool) : ℝ :=
  if b then FuksFatesDiploid10245.p lam x y z else 1 - FuksFatesDiploid10245.p lam x y z

/-- An interval of length n has n + 2 parents, with independent updates conditional on them. -/
noncomputable def FuksFatesDiploid10245.evolve (lam : ℝ)
    (R : (n : ℕ) → (Fin n → Bool) → ℝ) (n : ℕ) (b : Fin n → Bool) : ℝ :=
  ∑ a : Fin (n + 2) → Bool,
    (∏ j : Fin n, FuksFatesDiploid10245.w lam (b j) (a j.castSucc.castSucc)
      (a j.succ.castSucc) (a j.succ.succ)) * R (n + 2) a

/-- Block probabilities from the symmetric Bernoulli initial law. -/
noncomputable def FuksFatesDiploid10245.P (lam : ℝ) : ℕ → (n : ℕ) → (Fin n → Bool) → ℝ :=
  Nat.rec (motive := fun _ : ℕ => (n : ℕ) → (Fin n → Bool) → ℝ)
    (fun n _ => (1 / ((2 : ℕ) : ℝ)) ^ n) (fun _ R => FuksFatesDiploid10245.evolve lam R)

noncomputable def FuksFatesDiploid10245.d (lam : ℝ) (t : ℕ) : ℝ :=
  FuksFatesDiploid10245.P lam t 1 (fun _ => true)

def wishpool_target_prop : Prop :=
  ∀ lam ∈ Set.Icc (0 : ℝ) 1,
    Tendsto (fun t : ℕ => FuksFatesDiploid10245.d lam t) atTop
      (𝓝 (1 / ((4 : ℕ) : ℝ) + lam / ((2 : ℕ) : ℝ)))
