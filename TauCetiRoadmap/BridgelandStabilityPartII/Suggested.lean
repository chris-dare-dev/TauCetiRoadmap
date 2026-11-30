import Mathlib
import TauCetiRoadmap.BridgelandStability.Suggested

/-!
# Bridgeland stability conditions on smooth projective varieties: target signatures

This file is not the roadmap. The roadmap is `README.md`, which carries every target, its API
and its Checks. This file prototypes the comparison relations of Layer 1, on top of the slicings
prototyped by the BridgelandStability roadmap, as suggested forms. It is not an exhaustive
checklist, and the names are suggestions. The declarations extend the namespace
`TauCetiRoadmap.BridgelandStability.Slicing` so that dot notation works on the prototyped
`Slicing`.

Prototyped here (Layer 1; Li, *A remark on stability conditions on smooth projective
varieties*, Definition 2.1 and §1; Li, *A real reduction of the manifold of Bridgeland stability
conditions*, Lemma 4.11):

* the transport of a slicing along a triangulated autoequivalence, `Slicing.mapEquiv`;
* the relations `s ⪅ t` (`Slicing.LE`) and `s ≲ t` (`Slicing.LT`), their transitivity and their
  invariance under autoequivalences;
* the Bayer property `s ⪅ s ⊗ L` and the Restriction-`N` property `s ⊗ L^N ≲ s[1]`, for an
  autoequivalence standing for tensoring with a line bundle.

Headline theorems of the README that are not stated here, because the pinned Mathlib and Tau Ceti
have no bounded derived category of coherent sheaves on a scheme (planned in
SchemeAndStackFoundations §2.18), no derived pullback, and no numerical Grothendieck group of a
variety: Polishchuk's transfer of t-structures (Layer 2), the group invariance theorem (Layer 3),
induced stability conditions along finite morphisms (Layer 4), the classification of stability conditions on curves of positive
genus (Layer 5), the stability conditions `σ^{B,ω}` on products of curves and their uniqueness
(Layer 6), the stability conditions on `ℙⁿ` (Layer 7), and Li's existence theorem for every smooth
projective complex variety (Layer 8).
-/

namespace TauCetiRoadmap.BridgelandStability

open CategoryTheory Limits Pretriangulated
universe v u

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ]
  [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]

namespace Slicing

/-- The transport of a slicing along a triangulated autoequivalence `e`: the slice of phase `θ`
is the essential image of `s.P θ` under `e.functor` (README, Convention 5). That it is again a
slicing is a target of Layer 1, admitted here. -/
noncomputable def mapEquiv (e : C ≌ C) [e.functor.CommShift ℤ] [e.functor.IsTriangulated]
    (s : Slicing C) : Slicing C where
  P θ X := s.P θ (e.inverse.obj X)
  isClosedUnderIsomorphisms := sorry
  containsZero := sorry
  shift_iff := sorry
  hom_eq_zero := sorry
  nonempty_hnFiltration := sorry

/-- `s ⪅ t`: every slice `s.P θ` lies in `t.P((-∞, θ])` (Li, Definition 2.1). -/
def LE (s t : Slicing C) : Prop :=
  ∀ (θ : ℝ) (X : C), s.P θ X → t.interval (Set.Iic θ) X

/-- `s ≲ t`: every slice `s.P θ` lies in `t.P((-∞, θ))` (Li, Definition 2.1). -/
def LT (s t : Slicing C) : Prop :=
  ∀ (θ : ℝ) (X : C), s.P θ X → t.interval (Set.Iio θ) X

theorem LE.trans {s t u : Slicing C} (h₁ : s.LE t) (h₂ : t.LE u) : s.LE u := by
  sorry

theorem LT.trans_LE {s t u : Slicing C} (h₁ : s.LT t) (h₂ : t.LE u) : s.LT u := by
  sorry

theorem LE.trans_LT {s t u : Slicing C} (h₁ : s.LE t) (h₂ : t.LT u) : s.LT u := by
  sorry

/-- Comparison is invariant under triangulated autoequivalences (Li, Lemma 2.2 (4)). -/
theorem LE_mapEquiv_iff (e : C ≌ C) [e.functor.CommShift ℤ] [e.functor.IsTriangulated]
    {s t : Slicing C} :
    (s.mapEquiv e).LE (t.mapEquiv e) ↔ s.LE t := by
  sorry

/-- The **Bayer property** with respect to an autoequivalence `L` standing for `- ⊗ O(H)`:
`s ⪅ s ⊗ O(H)` (Li, §1). -/
def BayerProperty (L : C ≌ C) [L.functor.CommShift ℤ] [L.functor.IsTriangulated]
    (s : Slicing C) : Prop :=
  s.LE (s.mapEquiv L)

/-- The **Restriction property** with respect to an autoequivalence `L_N` standing for
`- ⊗ O(N H)`: `s ⊗ O(N H) ≲ s[1]` (Li, §1), where `s[1]` is the transport along the shift. -/
def RestrictionProperty (L_N : C ≌ C) [L_N.functor.CommShift ℤ] [L_N.functor.IsTriangulated]
    [(shiftEquiv C (1 : ℤ)).functor.CommShift ℤ] [(shiftEquiv C (1 : ℤ)).functor.IsTriangulated]
    (s : Slicing C) : Prop :=
  (s.mapEquiv L_N).LT (s.mapEquiv (shiftEquiv C (1 : ℤ)))

end Slicing

end TauCetiRoadmap.BridgelandStability
