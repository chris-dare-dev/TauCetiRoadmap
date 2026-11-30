import Mathlib
import TauCetiRoadmap.BridgelandStability.Suggested

/-!
# Bridgeland stability conditions in families and their moduli: target signatures

This file is not the roadmap. The roadmap is `README.md`, which carries every target, its API
and its Checks. This file prototypes, as suggested forms, the part of the families definitions that
makes sense for an abstract family of triangulated categories indexed by the points of a base. It is
not an exhaustive checklist. It prototypes a
fibrewise collection of stability conditions with respect to class maps into one lattice `Λ`, a
common central charge, and the uniform support property of Bayer–Lahoz–Macrì–Nuer–Perry–Stellari,
Definition 21.15 (4). The names are suggestions.

Headline theorems of the README that are not stated here, because the pinned Mathlib and Tau Ceti
have no algebraic stacks, no bounded derived category of coherent sheaves on a scheme and no derived
base change (planned in SchemeAndStackFoundations §§1.19, 2.18): Lieblich's algebraic stack of
complexes (Layer 1), base change of local t-structures (Layer 2), openness of flatness and the
valuative criteria (Layer 3), HN structures over Dedekind schemes and Langton–Maruyama reduction
(Layer 5), the deformation theorem over a base (Layer 6), the moduli theorem (Layer 7), and the
existence of stability conditions on smooth projective families (Layer 8).
-/

namespace TauCetiRoadmap.BridgelandStabilityPartIII

open CategoryTheory Limits Pretriangulated TauCeti
open TauCetiRoadmap.BridgelandStability
open scoped TensorProduct

universe w v u

variable {ι : Type*} (C : ι → Type u) [∀ s, Category.{v} (C s)] [∀ s, Preadditive (C s)]
  [∀ s, HasZeroObject (C s)] [∀ s, HasShift (C s) ℤ]
  [∀ s (n : ℤ), (shiftFunctor (C s) n).Additive] [∀ s, Pretriangulated (C s)]
  [∀ s, EssentiallySmall.{w} (C s)]
  {Λ : Type*} [AddCommGroup Λ] (v : ∀ s, TriangulatedK0.{w} (C s) →+ Λ)

/-- A fibrewise collection of stability conditions: one on each fibre category `C s`, each with
respect to the class map `v s` into the common lattice `Λ` (README, §6.1; Bayer–Lahoz–Macrì–Nuer–
Perry–Stellari, Definition 20.1). -/
abbrev FiberwiseStability : Type _ := ∀ s, StabilityCondition (v s)

variable {C v}

/-- The central charges of a fibrewise collection, as maps out of the common lattice `Λ`, agree.
Over a connected base, a stability condition over `S` with a relative Mukai homomorphism has this
property; universal local constancy of central charges (Definition 20.1 (1)) is a condition on
families of objects, which this abstract prototype does not see. -/
def FiberwiseStability.HasCommonCentralCharge (σ : FiberwiseStability C v) : Prop :=
  ∀ s t, (σ s).Z = (σ t).Z

/-- The uniform support property (Definition 21.15 (4)): one quadratic form on `Λ ⊗ ℝ` witnesses
the support property of every fibre. -/
def FiberwiseStability.UniformSupport (σ : FiberwiseStability C v) : Prop :=
  ∃ Q : QuadraticForm ℝ (ℝ ⊗[ℤ] Λ), ∀ s, (σ s).SupportProperty Q

end TauCetiRoadmap.BridgelandStabilityPartIII
