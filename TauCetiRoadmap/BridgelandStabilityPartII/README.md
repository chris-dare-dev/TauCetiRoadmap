# Roadmap: Bridgeland stability conditions on smooth projective varieties

**Summary.** Let `X` be a smooth projective variety over an algebraically closed field `k` of
characteristic zero, for instance `ℂ`, and `D(X)` its bounded derived category of
coherent sheaves. The headline theorem is Chunyi Li's: `D(X)` carries a Bridgeland stability
condition, with the support property, for every such `X`. The proof needs no Bogomolov–Gieseker
inequality. It builds stability conditions on a power `Eⁿ` of an elliptic curve, pushes them down to
`ℙⁿ` along the finite quotient of `Eⁿ` by signs and permutations, and restricts them to `X` along an
embedding `X ↪ ℙⁿ`.

Each step is a general theorem, and the roadmap builds it as one.

- *Induced stability conditions.* For a finite morphism `f : Y → X` of smooth projective varieties, a
  stability condition on one side induces one on the other (Polishchuk; Li):
  - on `X`, `E` is semistable of phase `θ` when `f^*E` is;
  - on `Y`, `E` is semistable of phase `θ` when `f_*E` is.

  Each holds under a phase inequality for `f^*f_*`, respectively for `f_*𝒪_Y ⊗ −`.
- *Comparison of slicings.* Two relations, `σ ⪅ ω` and `σ ≲ ω`, compare slicings. They control the
  phase inequality through the *Bayer property* `σ ⪅ σ ⊗ 𝒪(H)` and the *Restriction-`N`
  property* `σ ⊗ 𝒪(NH) ≲ σ[1]`.
- *Invariance.* A connected algebraic group acting on `X`, such as translations of an abelian variety
  or tensoring by its `Pic⁰`, fixes every numerical stability condition (Polishchuk;
  Li–Macrì–Perry–Stellari–Zhao).
- *Curves.* On a curve of positive genus, the universal cover of `GL⁺(2, ℝ)` acts freely and
  transitively on numerical stability conditions (Bridgeland; Macrì).
- *Products of curves.* On a product of curves of positive genus, Liu's construction gives stability
  conditions `σ^{B,ω}` for rational `B` and rational `ω > 0`. Their central charge is
  `−∫ e^{−(B + iω)H} ch`, and every skyscraper sheaf is stable of phase `1`. A stability condition
  there is determined by its central charge and the phase of a skyscraper sheaf.
- *Projective space.* `ℙⁿ = Symⁿ ℙ¹` is the quotient of `(ℙ¹)ⁿ` by `Sₙ`. Push-down to `ℙⁿ` uses a
  filtration of the structure sheaf of `(ℙ¹)ⁿ ×_{ℙⁿ} (ℙ¹)ⁿ` by twisted graphs of permutations,
  built from double Schubert polynomials.

The roadmap builds on BridgelandStability (slicings, the support property, the deformation theorem,
the group actions and tilting) and on SchemeAndStackFoundations (the derived category of coherent
sheaves, derived pullback, pushforward, duality, Chern characters and Riemann–Roch). From the Tau
Ceti library it uses abelian varieties and Albanese varieties, Picard functors, finite quotients,
lattice Harder–Narasimhan filtrations and reflection-group invariant theory.

Layer 0 sets up `D(X)` and the actions on its stability conditions. Layer 1 builds the comparison
relations. Layer 2 builds Polishchuk's transfer of t-structures and constant families of
t-structures. Layer 3 proves invariance under connected groups, and Layer 4 builds induced
stability conditions along finite morphisms. Layer 5 treats curves and Layer 6 products of curves.
Layer 7 builds the stability conditions on `ℙⁿ`, and Layer 8 proves the existence theorem. Layer 9
holds the worked examples.

## How to read the build

Each section names the objects it fixes and the facts later sections use, then lists targets
introduced by "Define", "Construct" or "Prove". Layers are in build order, and each *Needs:* line names
the inputs of the statement and of the route sketched. Where a source is brief, the roadmap states
the missing step as a target of its own. These are:

- the derived Serre duality and resolution statements of §0.1;
- the `n`-dimensional Lemma 10.1 (§0.4);
- the support lemma for `Pic⁰`-invariant objects (§3.1);
- the weak stability conditions behind Liu's construction (§6.2);
- the coordinate-free globalisation of the Schubert filtration (§7.2);
- the support property of restricted stability conditions (§§4.1, 8.1).

`Suggested.lean` prototypes only the comparison relations of Layer 1. The geometric layers need the
derived category of coherent sheaves, which is not at the pins.

## Conventions

These choices are part of the specification. BridgelandStability's conventions are in force. In
particular these are:

- phases;
- the half-open heart `P((0, 1])`;
- the class map `v : K₀ → Λ`, with `Λ` free of finite rank;
- the quadratic-form support property;
- the left actions of its §6.

1. **Base field and varieties.** The base field `k` is algebraically closed of characteristic zero.
   Every statement is made for an arbitrary such `k`; the sources work over `ℂ`, and their proofs use
   only that `k` is algebraically closed of characteristic zero. A *variety* is an integral separated
   scheme of finite type over `Spec k`. "Smooth projective variety" means smooth and projective over
   `Spec k`, with projectivity in the sense of Tau Ceti's `Scheme.IsProjectiveOver k`. Points are closed points,
   and `n = dim X`.
2. **The derived category.** `D(X)` is SchemeAndStackFoundations' `DCoh X` (§2.18 there): the full
   triangulated subcategory of `DQCoh X` of complexes with bounded coherent cohomology. `Coh(X) ⊂ D(X)`
   is the heart of the standard t-structure. `Hⁱ(E)` is the `i`-th cohomology sheaf, and `k(x)` is
   Tau Ceti's `Scheme.skyscraperResidueField x`.
3. **Functors.** `f^*`, `f_*` and `⊗` are the derived pullback, the derived pushforward and the derived
   tensor product of SchemeAndStackFoundations §2.18, restricted to `D(−)`. `f^!` is the right
   adjoint of §2.19 there.
4. **Lattices.** `χ(E, F) = Σᵢ (−1)ⁱ dim Hom(E, F[i])` is the Euler form on `K₀(D(X))` for smooth
   projective `X`. `K_num(X)` is the quotient of `K₀(D(X))` by its left kernel. A class map `v` is
   *numerical* when it factors through `K₀(D(X)) → K_num(X)`, and a stability condition is numerical
   when its class map is. The roadmap computes `K_num` only for curves and projective spaces (§0.2).
   It uses no finiteness of `K_num(X)` in general, since every lattice it uses is given explicitly.
5. **Autoequivalence actions.** For a triangulated autoequivalence `Φ` of `D(X)` and a compatible
   automorphism `g` of `Λ`, `Φ · σ` is BridgelandStability §6.2's action. On slicings it is
   `(Φ · P)(θ) = Φ(P(θ))`, the essential image (`Slicing.mapEquiv` in `Suggested.lean`). For a line
   bundle `L`, `σ ⊗ L` is the action of `− ⊗ L`. So `P_{σ⊗L}(θ) = P(θ) ⊗ L` and
   `Z_{σ⊗L}(E) = Z(E ⊗ L⁻¹)`. `σ[1]` is the action of the shift; it equals the action of `1 ∈ ℂ` (the
   Checks of BridgelandStability §6.2).
6. **Comparison relations.** `σ ⪅ ω` means `P_σ(θ) ⊂ P_ω((−∞, θ])` for every `θ`, and `σ ≲ ω` means
   `P_σ(θ) ⊂ P_ω((−∞, θ))` (Li 2026, Definition 2.1). They are relations on slicings, and apply to
   pre-stability conditions through their slicings. For an ample divisor `H`:
   - `σ` has the *Bayer property* when `σ ⪅ σ ⊗ 𝒪(H)`;
   - `σ` has the *Restriction-`N` property* when `σ ⊗ 𝒪(NH) ≲ σ[1]`.
7. **Geometric stability conditions.** `σ` is *geometric* when every `k(x)` is `σ`-stable and all
   `k(x)` have the same phase.
8. **Induced stability conditions.** For a finite morphism `f : Y → X` of smooth projective varieties,
   there are two constructions (Li 2026, Definition 3.1):
   - the *pushforward* `f_♯ σ_Y` of a pre-stability condition on `D(Y)` has
     `P(θ) = {E ∈ D(X) : f^*E ∈ P_{σ_Y}(θ)}` and central charge `Z ∘ f^*`;
   - the *pullback* `f^♯ σ_X` of a pre-stability condition on `D(X)` has
     `P(θ) = {E ∈ D(Y) : f_*E ∈ P_{σ_X}(θ)}` and central charge `Z ∘ f_*`.

   Their class maps are `v ∘ f^*` and `v ∘ f_*`, into the image lattices. The Lean names are
   `pushforwardStab` and `pullbackStab`. The name records where the result lives: `f_♯` lands on the
   target of `f`, and `f^♯` on its source.
9. **Elliptic curves, products and quotients.** `E` is a fixed elliptic curve over `k` with origin `0`.
   - `ε : E → ℙ¹` is the quotient by `±1`, given by the Weierstrass `x`-coordinate.
   - `h = εⁿ : Eⁿ → (ℙ¹)ⁿ`.
   - `s : (ℙ¹)ⁿ → ℙⁿ` sends `n` points to the binary form of degree `n` vanishing on them.
   - `π = s ∘ h : Eⁿ → ℙⁿ`.

   On `Eⁿ`, `Hᵢ` is the fibre over `0 ∈ E` of the `i`-th projection, and `H = H₁ + ⋯ + Hₙ`.

## Layer 0: derived categories of varieties

### 0.1 Size, finiteness and duality

For a smooth projective variety `X`, prove:

- every object of `D(X)` is isomorphic to a bounded complex of locally free sheaves of finite rank.
  The route: resolve by finite sums of twists `𝒪(−m)` of a fixed ample `𝒪(1)` (Serre's theorem), and
  stop after `n` steps, where the kernel is locally free by finite global dimension of the local
  rings (Mathlib `HasProjectiveDimensionLE`);
- hence `D(X)` is essentially small, and BridgelandStability's `TriangulatedK0 (D(X))` exists;
- `Hom(E, F[i])` is a finite-dimensional `k`-vector space for all `E, F ∈ D(X)`, and vanishes for
  `|i|` large;
- **Serre duality**: `Hom(E, F[i]) ≅ Hom(F, E ⊗ ω_X[n − i])^∨`, naturally in `E` and `F`. The route
  goes from SchemeAndStackFoundations §2.20 (`cm_serre_duality`), which treats sheaves, through the
  first bullet and the adjunction `f_* ⊣ f^!` of §2.19 for the structure morphism;
- the **Tor-amplitude bound**: if `E` has cohomology sheaves in degrees `[a, b]` and `F` is a coherent
  sheaf, then `E ⊗ F` has cohomology sheaves in degrees `[a − n, b]`.

*Needs:* SchemeAndStackFoundations §§2.18–2.20; Tau Ceti ampleness (`LineBundle/Ample.lean`) and
cohomology of projective space (`Cohomology/ProjectiveSpace/`); Mathlib `EssentiallySmall`,
`HasProjectiveDimensionLE`.

### 0.2 Numerical lattices

Define `χ` and `K_num(X)` as in Convention 4. Prove:

- the left and right kernels of `χ` agree, by Serre duality;
- for a morphism `f` of smooth projective varieties, `f^*` descends to `K_num`, and so does `f_*` when
  `f` is finite. This follows from `χ(f^*E, F) = χ(E, f_*F)` and `χ(f_*E, F) = χ(E, f^!F)`;
- `K_num(C) ≅ ℤ²` by rank and degree for a smooth projective curve `C`, with
  `χ((r₁, d₁), (r₂, d₂)) = r₁d₂ − r₂d₁ + r₁r₂(1 − g)`, from curve Riemann–Roch;
- `K_num(ℙⁿ) ≅ ℤ^{n+1}`, with basis the classes of `𝒪, 𝒪(−1), …, 𝒪(−n)`, by the resolution of the
  diagonal or the cohomology of the `𝒪(m)`.

*Needs:* §0.1; SchemeAndStackFoundations §§2.19, 5.7, 5.8; Tau Ceti curve Riemann–Roch
(`WeilDivisor/Scheme/RiemannRoch/`).

### 0.3 Actions on stability conditions

Prove the following.

- `− ⊗ L` for a line bundle `L`, `t_a^*` for a translation `t_a` of an abelian variety, pullback along
  an automorphism of `X`, and the shift are triangulated autoequivalences of `D(X)`. They are
  compatible with every numerical class map, and so act on numerical stability conditions by
  BridgelandStability §6.2.
- `(σ ⊗ L) ⊗ L' = σ ⊗ (L ⊗ L')` and `σ ⊗ 𝒪 = σ`. Each of these actions commutes with the action of
  `GL2PlusCover` and with the shift. For an automorphism `α`, `α^* · (σ ⊗ L) = (α^* · σ) ⊗ α^*L`.
- For a finite morphism `f`, `(f_♯σ) ⊗ L = f_♯(σ ⊗ f^*L)` whenever `f_♯σ` is a pre-stability
  condition (Li 2026, Lemma 3.2), and `(f^♯σ) ⊗ f^*L = f^♯(σ ⊗ L)`, by the projection formula.
- For a finite `f : Y → X`, an automorphism `α` of `Y` and an automorphism `ᾱ` of `X` with
  `f ∘ α = ᾱ ∘ f`, `f_♯(α^* · σ) = ᾱ^* · f_♯σ`.

*Needs:* §0.2; BridgelandStability §6.2; SchemeAndStackFoundations §2.18 (`projectionFormula`); Tau
Ceti abelian varieties and translations (`AlgebraicGeometry/AbelianVariety/`).

### 0.4 Skyscraper sheaves and geometric stability conditions

Define geometric stability conditions (Convention 7). Prove:

- **Equal phases** (Fu–Li–Zhao, Proposition 2.9). If every `k(x)` is stable for a numerical stability
  condition on a connected smooth projective `X`, they all have the same phase.
- **The `n`-dimensional Lemma 10.1** (Fu–Li–Zhao, Lemma 2.11, after Bridgeland, *K3 surfaces*,
  Lemma 10.1). Let `σ` be geometric with every `k(x)` in `P(1)`. Then:
  - every coherent sheaf lies in `P((−n + 1, 1])`;
  - every `F ∈ P((0, 1])` has `Hⁱ(F) = 0` unless `−n + 1 ≤ i ≤ 0`;
  - if `n ≥ 2`, then `H^{−n+1}(F)` is torsion-free for every `F ∈ P((0, 1])` that is not a
    skyscraper sheaf, and every torsion sheaf lies in `P((−n + 2, 1])`.

  The proof uses Serre duality and one further fact, which is a target here. If
  `Hom(F, k(x)[i]) = 0` for every `x` and every `i` outside `[0, n − 1]`, then `F` is
  quasi-isomorphic to a complex of locally free sheaves of length `n`. This follows from the local
  criterion for projective dimension over the local rings.

*Needs:* §§0.1–0.3.

## Layer 1: comparison relations

### 1.1 The relations

Define `Slicing.mapEquiv` for a triangulated autoequivalence (Convention 5), and define `σ ⪅ ω` and
`σ ≲ ω` (Convention 6), as in `Suggested.lean`. Prove:

- `⪅` is reflexive and transitive, and `≲` implies `⪅`. Mixed transitivity holds: `σ ⪅ ω ≲ τ` and
  `σ ≲ ω ⪅ τ` both give `σ ≲ τ`.
- **Li 2026, Lemma 2.2** (= Li 2025, Lemma 4.11), for stability conditions. The following are
  equivalent:
  - `σ ⪅ ω`;
  - `φ⁺_ω(E) ≤ φ_σ(E)` for every `σ`-stable `E`;
  - `φ_ω(E) ≤ φ⁻_σ(E)` for every `ω`-stable `E`;
  - `Φ · σ ⪅ Φ · ω` for every triangulated autoequivalence `Φ`.

  The same holds for `≲`, with strict inequalities. The last equivalence holds for every pair of
  slicings.
- `σ ⪅ ω` ⇔ `g · σ ⪅ g · ω` for every `g ∈ GL2PlusCover`.
- `σ ⪅ σ[1]` and `σ ≲ σ[1]`, since `P_{σ[1]}(θ) = P_σ(θ + 1)`.

*Needs:* BridgelandStability §§0.2–0.3, 3.3, 6.2.

**Checks.**
- On `D(Vect)` (BridgelandStability §8.1), `λ · σ₀` has slicing `φ ↦ P₀(φ + Re λ)`. So
  `λ · σ₀ ⪅ μ · σ₀` exactly when `Re λ ≤ Re μ`, and `≲` holds exactly when `Re λ < Re μ`. In
  particular `⪅` is not antisymmetric on stability conditions: `λ` and `λ + i` give the same
  slicing.

### 1.2 The Bayer and Restriction properties

Define the two properties of Convention 6 (`BayerProperty`, `RestrictionProperty`). Prove:

- If `σ` has the Bayer property for `H`, then `σ ⊗ 𝒪(aH) ⪅ σ ⊗ 𝒪(bH)` for integers `a ≤ b`.
- If `σ` has the Bayer property and the Restriction-`N` property, then `σ ⊗ 𝒪(aH) ≲ σ[j]` for all
  `j ≥ 1` and `0 ≤ a ≤ jN` (Li 2026, (6.6)).
- Both properties are preserved by the action of `GL2PlusCover`, and by pullback along automorphisms
  `α` of `X` with `α^*𝒪(H) ≅ 𝒪(H)`.

*Needs:* §§0.3, 1.1.

## Layer 2: transfer of t-structures and constant families

### 2.1 Extension and transfer

Work in `DQCoh` as the cocomplete enlargement of `D(−)`. Prove the following.

- **Polishchuk, Lemma 2.1.1.** For smooth projective `X`, every t-structure on `D(X)` extends to
  `DQCoh X`. The extended aisle is generated under extensions, coproducts and positive shifts by the
  aisle of `D(X)`, and the extension restricts back to the original t-structure. Smoothness makes
  every object of `D(X)` compact in `DQCoh X`. That is the hypothesis of the
  Alonso–Jeremías–Souto generation theorem the extension uses (Li 2026, footnote to
  Proposition 3.4); the roadmap proves that theorem here in the form needed.
- **Polishchuk, Theorem 2.1.2.** Let `Φ` be an exact coproduct-preserving functor with a left adjoint
  `Ψ`, both preserving the bounded coherent subcategories. If `ΦΨ` is right t-exact and
  `D₁ = Φ⁻¹(D₂)`, then `D₁^{≥0} = Φ⁻¹(D₂^{≥0})` defines a t-structure on `D₁` for which `Φ` is
  t-exact. If moreover `Φ` kills no nonzero object, then `D₁^{≤0} = Φ⁻¹(D₂^{≤0})`, and a Noetherian
  heart transfers.

*Needs:* §0.1; SchemeAndStackFoundations §2.18 (`DQCoh`, compact generation by perfect complexes);
Mathlib `TStructure`.

### 2.2 Constant families and openness of the heart

For a smooth projective variety `S`, prove the following.

- **Constant family of t-structures** (Polishchuk, Theorem 3.3.6; Abramovich–Polishchuk). A bounded
  t-structure on `D(M)` with Noetherian heart `A` induces a t-structure on `D(M × S)` with heart
  `A_S = {E : p_*(E ⊗ q^*𝒪(m)) ∈ A for m ≫ 0}`. Here `p` and `q` are the projections and `𝒪(1)` is
  ample on `S`. The heart is Noetherian.
- **Torsion along divisors** (Abramovich–Polishchuk, Corollaries 3.1.3 and 3.3.3, as used in Liu,
  Theorem 3.3 and Lemmas 4.2–4.3). For an effective divisor `D ⊂ S`, every object of `A_S` has a
  maximal subobject that is torsion along `D`. An object that is torsion-free along `D` restricts
  into the heart `A_D` on `M × D`.
- **Openness of the heart** (Polishchuk, Proposition 2.3.7). This is for the family of
  autoequivalences given by an action of a connected smooth algebraic group on `M`, through the
  constant family over the group.
- **Supports.** The two bullets above hold, with the same proofs, for the categories with support
  `D_{T}(M)` of §3.1 and the corresponding `D_{T × S}(M × S)`. These are the forms that §§3.2 and 6.4
  use (Li–Macrì–Perry–Stellari–Zhao, Remark 2.25).
- **Rational central charges.** The heart of a numerical stability condition whose central charge
  takes values in `ℚ ⊕ iℚ` is Noetherian (Abramovich–Polishchuk, Proposition 5.0.1, as in Liu,
  Remark 4.5). Such stability conditions are dense in `Stab_Λ(D(M))`, by the deformation theorem of
  BridgelandStability §5.1.

*Needs:* §2.1; BridgelandStability §§1.1, 5.1; SchemeAndStackFoundations §§2.18, 2.20.

## Layer 3: invariance under connected group actions

### 3.1 Categories with support and `Pic⁰`-invariant objects

For a morphism `X → B` and a closed subset `T ⊂ B`, define the full triangulated subcategory
`D_T(X) ⊂ D(X)` of objects set-theoretically supported over `T`. Define stability conditions and
their restrictions on it (Li–Macrì–Perry–Stellari–Zhao, §3). Prove the following.

- **Support lemma** (Li–Macrì–Perry–Stellari–Zhao, Lemma 3.3; Fu–Li–Zhao, Lemma 2.12). Let `A` be an
  abelian variety and `a : X → A` a morphism. If an object `E` of `D(X)` is isomorphic to
  `E ⊗ a^*P` for every `P ∈ Pic⁰(A)`, then `a(Supp E)` is a finite set of points. When `a` is
  finite, `Supp E` is then finite.

The route is Polishchuk's *Abelian varieties, theta functions and the Fourier transform*,
Proposition 11.8, through Mukai's Fourier transform. The roadmap builds the Fourier–Mukai
equivalence `D(A) ≃ D(Â)`, whose kernel is the Poincaré bundle, to the extent this route needs.

*Needs:* §0.3; Tau Ceti abelian varieties, dual abelian varieties and Picard functors
(`AlgebraicGeometry/AbelianVariety/`, `AlgebraicGeometry/PicardFunctor/`); the Poincaré bundle of
AbelianSchemesAndArithmeticModuliPartII P2.3.

### 3.2 The invariance theorem

Prove the following (Li–Macrì–Perry–Stellari–Zhao, Theorem 2.23 and Remark 2.24; Polishchuk,
Theorem 3.5.1, whose proof Li–Macrì–Perry–Stellari–Zhao complete).

- Every Noetherian bounded t-structure on `D(X)`, or on `D_T(X)`, is invariant under the action of a
  connected smooth algebraic group `G` acting through a kernel.
- If `v` is numerical, every stability condition with respect to `v` is `G(k)`-invariant.

Prove both for the actions used later (Li–Macrì–Perry–Stellari–Zhao, Examples 2.21 and 2.22):

- translations of an abelian variety `A` on `A × M`;
- tensoring by `Pic⁰(A)` pulled back along a morphism `X → A`, in particular along the Albanese
  morphism and along the projections of a product of curves.

The kernels are the structure sheaf of the graph of the action and the pullback of the Poincaré
bundle.

*Needs:* §§2.2, 3.1.

### 3.3 The Bayer property for products with a curve

Prove Li 2026, Lemma 2.3. Let `C` be a smooth projective curve of genus at least one, `M` a smooth
projective variety, `σ` a numerical stability condition on `C × M`, `q ∈ C` and `H = {q} × M`. Then
`σ ⪅ σ ⊗ 𝒪(H)`. The proof uses:

- the triangle `ι_*ι^*F[−1] → F ⊗ 𝒪(−H) → F → ι_*ι^*F`, for `ι : H ↪ C × M`;
- invariance under `Pic⁰(C)` (§3.2), together with §3.1, to see that the HN factors of `ι_*ι^*F` are
  supported on `H`;
- §1.1.

*Needs:* §§1.1, 3.1, 3.2.

## Layer 4: induced stability conditions along finite morphisms

### 4.1 Pullback

Prove Polishchuk's Corollary 2.2.2 in the following form. Let `f : Y → X` be a finite morphism of
smooth projective varieties. Let `σ` be a stability condition on `D(X)` with respect to `(Λ, v)` such
that `f_*𝒪_Y ⊗ P_σ(θ) ⊂ P_σ([θ, ∞))` for every `θ`. Then:

- `f^♯σ` (Convention 8) is a stability condition on `D(Y)` with respect to the image lattice of
  `v ∘ f_*`;
- an object `E` is `f^♯σ`-semistable of phase `θ` exactly when `f_*E` is `σ`-semistable of phase `θ`,
  and `f_*` maps HN filtrations to HN filtrations;
- the support property holds with the same quadratic form restricted to the image lattice, because
  `f_*` sends semistable objects to semistable objects of the same phase.

Polishchuk predates the support property, and Li 2025, Proposition 6.4, proves it only for
hypersurfaces.

*Needs:* §§0.2, 2.1; BridgelandStability §§2.3, 3.1.

### 4.2 Pushforward

Prove Li 2026, Proposition 3.4, with its hypotheses made explicit. Let `f : Y → X` be a finite
surjective morphism of smooth projective varieties. Then `f` is flat, its relative dualising sheaf
`ω_f` is invertible, and `f^*` has the left adjoint `f_*(− ⊗ ω_f)`. Let `σ` be a stability condition on
`D(Y)` with respect to `(Λ, v)` such that `f^*f_*P_σ(θ) ⊂ P_σ((−∞, θ])` for every `θ`. Then `f_♯σ` is a
stability condition on `D(X)` with respect to the image lattice of `v ∘ f^*`. The route is §2.1
applied to `Φ = f^*` and `Ψ = f_*(− ⊗ ω_f)`:

- the hypothesis gives `f^*Ψ(P_σ(θ)) ⊂ P_σ([θ, ∞))` by adjunction;
- `f^*` is conservative because `f` is surjective;
- HN filtrations descend as in Polishchuk's Proposition 2.2.1 and Corollary 2.2.2.

Prove Li 2026, Lemma 3.3, for both relations. If `σ ⪅ ω`, then `f_♯σ ⪅ f_♯ω` and `f^♯σ ⪅ f^♯ω`,
and likewise for `≲`, whenever both sides are pre-stability conditions.

*Needs:* §§1.1, 2.1, 4.1; SchemeAndStackFoundations §2.19 (`f^!`, and `f^! = f^* ⊗ ω_f` for finite flat
`f`).

### 4.3 The fibre-product criterion

Let `f : Y → X` be finite surjective and `Z = Y ×_X Y ⊂ Y × Y`, with `p₁` and `p₂` the projections of
`Y × Y`. Prove `f^*f_* ≅ p_{2*}(p_1^*(−) ⊗ 𝒪_Z)` by flat base change. Then prove the criterion that
turns the hypothesis of §4.2 into a statement about `𝒪_Z`. Suppose `𝒪_Z` has a finite filtration in
`Coh(Y × Y)` whose graded pieces are `𝒪_{Γ_g} ⊗ p_2^*L_g^{−1}`, where:

- `Γ_g` is the graph of an automorphism `g` of `Y` with `g^* · σ = σ`;
- `L_g` is an effective line bundle with `σ ⪅ σ ⊗ L_g`.

Then the hypothesis of §4.2 holds. Li 2026 uses Proposition 3.4 in this form in Lemma 6.1 and
Proposition 6.2.

*Needs:* §§1.1, 4.2; SchemeAndStackFoundations §2.18 (`torIndependent_baseChange`).

### 4.4 Isogenies

For an abelian variety `A` and `m ≥ 1`, let `π_m : A → A` be multiplication by `m`. Prove:

- `(π_m)_*π_m^*F ≅ ⊕_{L ∈ Â[m]} F ⊗ L`;
- `π_m^*(π_m)_*F ≅ ⊕_{g ∈ A[m]} t_g^*F`.

Here `Â[m]` and `A[m]` are the `m`-torsion line bundles and points. Prove Li 2026, Lemma 5.3: `π_m^♯σ`
and `(π_m)_♯σ` are stability conditions for every numerical stability condition `σ` on `A`. The
proof combines these decompositions, invariance (§3.2), and §§4.1–4.2.

*Needs:* §§3.2, 4.1, 4.2; Tau Ceti `AbelianVariety.IsIsogeny`, `EllipticCurve/Scheme/MulBy.lean`.

## Layer 5: curves

### 5.1 Slope stability and the standard stability condition

For a smooth projective curve `C`, prove the Harder–Narasimhan theorem for coherent sheaves by slope
`deg / rank`, with torsion sheaves of slope `+∞`. The route is Tau Ceti's lattice Harder–Narasimhan
theorem `TauCeti.RankDegree`, applied to the lattice of saturated subsheaves of a vector bundle, and
combined with the torsion filtration. Then prove:

- `Z(E) = −deg E + i · rank E` is a stability function on `Coh(C)` with the HN property (Bridgeland
  2007, Example 5.4);
- the resulting stability condition `σ_C`, numerical with `Λ = K_num(C)`, satisfies the support
  property;
- every `k(x)` is stable of phase `1` in `σ_C`.

*Needs:* §§0.2, 0.4; BridgelandStability §§2.1, 2.3, 3.1; Tau Ceti `TauCeti.RankDegree`.

**Checks.**
- In `σ_C`, every `k(x)` is stable of phase `1`, and for `n = 1` the first two clauses of the
  `n`-dimensional Lemma 10.1 (§0.4) say that `P((0, 1]) = Coh(C)`.

### 5.2 Classification in positive genus

Prove Macrì's theorem (Macrì, Theorem 2.7; Bridgeland 2007, Theorem 9.1, for genus one). For a smooth
projective curve `C` of genus at least one, `GL2PlusCover` acts freely and transitively on the
numerical stability conditions on `D(C)`. So every such stability condition is `g · σ_C` for a unique
`g`. The route has three parts:

- the triangle lemma (Macrì, Lemma 2.6, after Gorodentsev–Kuleshov–Rudakov);
- the proof of Macrì's Theorem 2.7 that every line bundle and every `k(x)` is stable in every
  stability condition;
- the central charge is a real isomorphism `K_num(C) ⊗ ℝ → ℂ`.

*Needs:* §5.1; BridgelandStability §§5.1, 6.1, 6.2.

## Layer 6: products of curves

### 6.1 The lattice

Let `X = C₁ × ⋯ × Cₙ`, with every `Cᵢ` of positive genus, and let `Hᵢ` be the class of a fibre of the
`i`-th projection. Define:

- `Λₙ = (ℤ ⊕ ℤ)^{⊗n} ≅ ℤ^{2ⁿ}`;
- `vₙ(E) = (H_{j₁} ⋯ H_{j_s} · ch_{n−s}(E))`, over subsets `j₁ < ⋯ < j_s`.

Prove that `vₙ` takes integral values and factors through `K_num(X)` (Li–Macrì–Perry–Stellari–Zhao,
Lemma 4.3). The route is Grothendieck–Riemann–Roch for the projections, with
`td_C = 1 + (1 − g)h`. For rational `B` and rational `ω > 0`, put
`Z^{B,ω}(E) = −∫ e^{−(B + iω)H} ch(E)`, with `H = H₁ + ⋯ + Hₙ`. Prove that `Z^{B,ω}` factors through
`vₙ`, and Li–Macrì–Perry–Stellari–Zhao, Lemma 4.4: it is the central charge `Z_C^{ω,ω,B}` of the
construction of §6.3.

*Needs:* §0.2; SchemeAndStackFoundations §§5.7, 5.8.

### 6.2 Weak stability conditions on products with a curve

Let `M` be a smooth projective variety, `S` a smooth projective curve, and `σ` a numerical stability
condition on `D(M)` whose central charge takes values in `ℚ ⊕ iℚ`. Build Liu's weak stability
condition on `D(M × S)` (Liu, §3), as follows.

- Define weak stability functions and weak stability conditions on a triangulated category, extending
  BridgelandStability §§2.1–2.3 by allowing nonzero objects with central charge zero, as in Liu, §3.
- Define the heart `A_S` of §2.2 and the weak central charge `Z_S` (Liu, Theorem 3.3), as the leading
  coefficient of `Z(p_*(E ⊗ q^*𝒪(m)))` for `m ≫ 0`.
- Prove Liu's Theorem 3.3, Proposition 3.10, Corollary 3.11, Lemma 3.12, Proposition 3.13 and
  Proposition 3.14. These give the HN property of the slope functions `μ₁` and `μ₂` on `A_S`, and
  the restriction of `A_S` to the fibres over `S`.
- Prove the positivity lemma in Liu's form, Lemmas 4.2 and 4.3: `bc − ad ≥ 0` for the four
  coefficients of `Z(p_*(E ⊗ q^*𝒪(m)))` of a `t`-flat fibrewise semistable `E` (Bayer–Macrì,
  *Projectivity and birational geometry of Bridgeland moduli spaces*, Positivity Lemma 3.3,
  together with Liu, Lemma 3.8).

*Needs:* §§0.1–0.3, 2.2; BridgelandStability §§1.1, 2.1–2.3, 7.1; Mathlib Noetherian objects.

### 6.3 The Liu construction

Prove Liu's Theorems 4.7 and 5.9, in the form of Li–Macrì–Perry–Stellari–Zhao, Theorem 4.1, which adds
the parameter `B` (called `β` there).

- Tilt `A_S` at the slope `ν_t` (BridgelandStability §7.1).
- Take the central charge `Z_S^{s,t,β}` of Li–Macrì–Perry–Stellari–Zhao, (4.6).
- Prove that for rational `s, t > 0` and rational `β` this gives a stability condition on `M × S`
  with rational central charge (Liu, Proposition 4.6 and Theorem 4.7).
- Prove that it satisfies the support property on the lattice `Λ ⊕ (Λ / ker Z)` (Liu, Remark 5.8; `Λ̃` in Li–Macrì–Perry–Stellari–Zhao).
  The route is the quadratic inequalities of Liu, Lemmas 5.5–5.7, with inputs Bayer–Macrì–Stellari,
  Lemma A.6, and the further lemmas Liu cites there, each of which is a target here.

Because the output again has rational central charge, the construction iterates over the factors of a
product of curves.

*Needs:* §6.2; BridgelandStability §§3.1, 7.1.

### 6.4 Uniqueness

Prove the following.

- **Geometricity** (Fu–Li–Zhao, Theorem 1.1). For a product of curves of positive genus, and more
  generally for a connected smooth projective variety whose Albanese morphism is finite, every
  numerical stability condition is geometric. The route is:
  - `Pic⁰`-invariance along the Albanese morphism (§3.2) and the support lemma (§3.1);
  - Fu–Li–Zhao, Lemma 2.14: the Jordan–Hölder factors of `k(x)` have finite support, so `k(x)` is
    stable;
  - Fu–Li–Zhao, Theorem 2.13, and equal phases (§0.4).

  It uses Tau Ceti's Albanese variety.
- **Injectivity** (Li–Macrì–Perry–Stellari–Zhao, Theorems 1.1 and 3.11), in the two-lattice form of
  Theorem 3.11 and Remark 3.8. On a product of curves of positive genus, let `σ₁` and `σ₂` be
  stability conditions with respect to numerical class maps `v₁` and `v₂`, with
  `Z₁ ∘ v₁ = Z₂ ∘ v₂` and the same phase for one skyscraper sheaf. Then `σ₁` and `σ₂` have the same
  slicing. The route is the restriction to categories with support of §3.1
  (Li–Macrì–Perry–Stellari–Zhao, Propositions 3.1 and 3.5, Lemma 3.9), and their criterion for two
  slicings to agree (Lemmas 2.14 and 2.15).
- **Invariance** (Li–Macrì–Perry–Stellari–Zhao, Corollary 1.2). For a group acting on `X` by
  automorphisms compatibly with `v`, a stability condition is invariant exactly when its central
  charge is.

*Needs:* §§0.4, 3.1, 3.2; BridgelandStability §3.3; Tau Ceti Albanese variety (`AlgebraicGeometry/AbelianVariety/Albanese.lean`).

### 6.5 The stability conditions `σ^{B,ω}`

Prove Li–Macrì–Perry–Stellari–Zhao, Theorem 4.5. For `(B, ω) ∈ ℚ × ℚ_{>0}`, there is a stability
condition `σₙ^{B,ω}` on `D(C₁ × ⋯ × Cₙ)` with respect to `(Λₙ, vₙ)`, with central charge `Z^{B,ω}`,
in which every `k(x)` is stable of phase `1`. The route:

- build the `n` stability conditions of §6.3 that omit one factor each;
- show that the kernels of the corresponding projections of `Λₙ` meet in zero ((4.11) there);
- show that their hearts agree, by §6.4;
- deduce the support property on `Λₙ` itself from the support properties on the quotient lattices.
  This last step is Haiden–Sung, Lemma 7.5, whose proof the roadmap writes out for `Λₙ`.

Specialize to `X = Eⁿ`, writing `σ^{B,ω} = σₙ^{B,ω}`. Prove the following (Li 2026, Theorems 5.1
and 5.2, and (5.6)):

- `σ^{B,ω}` is the unique stability condition with central charge `Z^{B,ω}` and skyscrapers of
  phase `1`;
- it is invariant under signs and permutations of the factors, under translations and under
  `Pic⁰(Eⁿ)`;
- `σ^{B,ω} ⊗ 𝒪(H) = σ^{B+1,ω}`.

*Needs:* §§6.1, 6.3, 6.4.

### 6.6 Isogenies and the Restriction property

On `Eⁿ`, prove the scaling laws `(π_m)_♯σ^{B,ω} = m^{2n} · σ^{B/m², ω/m²}` and
`π_m^♯σ^{B,ω} = σ^{m²B, m²ω}`.

- Here `m^{2n} ·` scales the central charge and fixes the slicing.
- The route is the two-lattice injectivity of §6.4, together with
  `H^{n−j} ch_j(π_m^*F) = m^{2j} H^{n−j} ch_j(F)`.

Prove Li 2026, Proposition 5.4: for every `N ≥ 1` there exist `(B, ω)` with
`σ^{B,ω} ⊗ 𝒪(NH) ≲ σ^{B,ω}[1]`.

- The proof rescales both `B` and `ω`.
- By `σ^{B,ω} ⊗ 𝒪(H) = σ^{B+1,ω}` and §1.1, `B` may then be taken in `[0, 1)`.

With §3.3, such a `σ^{B,ω}` has both the Bayer property and the Restriction-`N` property for `H`.

*Needs:* §§0.3, 1.2, 3.3, 4.2, 4.4, 6.4, 6.5; BridgelandStability §§0.4, 4.3, 5.1. The proof uses
that `d(σ, ω) < 1` implies `ω ≲ σ[1]`, from the metric of BridgelandStability §4.3.

## Layer 7: projective space

### 7.1 Schubert polynomials and the bimodule filtration

Let `R = k[x₁, …, xₙ]`, with `Sₙ` permuting the variables. Define the divided-difference operators
`∂ᵢ = (1 − sᵢ)/(xᵢ − x_{i+1})`, and prove that `∂_w` does not depend on the reduced word chosen for
`w`. Define:

- the Schubert polynomials `𝔖_w = ∂_{w⁻¹w₀}(x₁^{n−1} x₂^{n−2} ⋯ x_{n−1})`;
- the double Schubert polynomials `𝔖_w(x; y) = ∂_{w⁻¹w₀} ∏_{i+j≤n}(xᵢ − y_j)`;
- `Δ_w = ∏_{(i,j) ∈ inv(w)} (xᵢ − x_j)`.

Prove:

- `{𝔖_w : w ∈ Sₙ}` is a basis of `R` as a free `R^{Sₙ}`-module. Freeness is Tau Ceti's
  Chevalley–Shephard–Todd theorem for the reflection group `Sₙ`; the Schubert basis is the target
  here.
- Macdonald's identities (Macdonald, *Notes on Schubert polynomials*, (6.1), (6.3) and (6.4)).
- The expansion of `h(τx)` in divided differences that Li uses without proof.
- Li 2026, (4.2): `𝔖_w(w'x; x) = (−1)^{ℓ(w)} δ_{w,w'} Δ_w(x)` for `ℓ(w') ≤ ℓ(w)`.
- **Li 2026, Lemma 4.1.** `R ⊗_{R^{Sₙ}} R` has a filtration by sub-bimodules
  `0 = Γ_{n(n−1)/2 + 1} ⊂ ⋯ ⊂ Γ₀` with `Γ_j / Γ_{j+1} ≅ ⊕_{ℓ(w) = j} Δ_w · R_w`. The isomorphism is
  given by the maps `F_w : f ⊗ g ↦ g(x_{w(1)}, …, x_{w(n)}) f`. Here `R_w` is `R` with right action
  twisted by `w`.
- **Intrinsic form.** `Γ_j` is the kernel of `⊕_{ℓ(w) < j} F_w : R ⊗_{R^{Sₙ}} R → ⊕_{ℓ(w) < j} R_w`.
  In other words, `Γ_j` consists of the functions on `Spec R ×_{Spec R^{Sₙ}} Spec R` that vanish on
  the graphs of every `w` with `ℓ(w) < j`.
- The `xᵢ`-degree of `Δ_w` is the number `aᵢ(w)` of inversions of `w` that involve `i`.

*Needs:* Tau Ceti `RepresentationTheory/SymmetricAlgebra/` (Chevalley–Shephard–Todd and freeness) and
`RingTheory/MvPolynomial/Symmetric/`; Mathlib `MvPolynomial`, `Equiv.Perm`.

### 7.2 The filtration on `(ℙ¹)ⁿ`

Prove:

- `ε : E → ℙ¹` is the quotient by `±1`, and is finite, flat and surjective of degree `2`;
- `s : (ℙ¹)ⁿ → ℙⁿ` is finite, flat and surjective of degree `n!`, and is the quotient by `Sₙ` (Tau
  Ceti `TauCeti.InvariantQuotient.quotient`);
- `π^*𝒪_{ℙⁿ}(1)` is numerically equivalent to `2H`: `s^*𝒪(1) = 𝒪(1, …, 1)` and `ε^*𝒪(1)` has degree
  `2`.

Then prove Li 2026, Corollary 4.2, which Li derives from Lemma 4.1 in one sentence.

- Fix conventions with `Y = (ℙ¹)ⁿ` and `Z = Y ×_{ℙⁿ} Y ⊂ Y × Y`.
- The left factor of `R ⊗_{R^{Sₙ}} R` is the first factor of `Y × Y`, with projection `p₁`; the
  right factor is the second, with projection `p₂`.
- `Γ_w = {(wy, y)}`.
- Each chart `U_p = (ℙ¹ ∖ {p})ⁿ` is `s⁻¹(V_p)` for an open `V_p ⊂ ℙⁿ`, so it is saturated, and
  `Z ∩ (U_p × Y) = U_p ×_{V_p} U_p`. The charts cover `Y` as `p` varies.

Define `E_j ⊂ 𝒪_Z` as the ideal of functions vanishing on the graphs
`Γ_w` with `ℓ(w) < j`. This is coordinate-free by the intrinsic form in §7.1, so it glues over the charts.
Prove
`E_j / E_{j+1} ≅ ⊕_{ℓ(w)=j} 𝒪_{Γ_w} ⊗ p_2^*L_w^{−1}`, with `L_w = 𝒪(a₁(w)) ⊠ ⋯ ⊠ 𝒪(aₙ(w))`.

- On each chart this is Lemma 4.1.
- The twist arises because, on `Γ_w`, the generator `Δ_w` is the restriction of a section of
  `p_2^*L_w` whose local expressions in different charts differ by units.
- In homogeneous coordinates that section is `∏_{(i,j) ∈ inv(w)} (xᵢ z_j − x_j zᵢ)`, in the
  coordinates of the factor fixed by the conventions above. The degree vector `a(w)` is computed in
  that factor; in the other factor it is permuted by `w`. Only effectiveness of `L_w` is used later.

*Needs:* §7.1; Tau Ceti `ProjectiveSpectrum/` (Proj, Segre products, `Scheme.IsProjectiveOver`) and
quotients by finite groups (`Quotient/FiniteGroup/`).

### 7.3 Pushing `σ^{B,ω}` down to `ℙⁿ`

Prove the following.

- **Li 2026, Lemma 6.1.** Let `τ = (−1, id)` on `E × M`, and let `σ` be a numerical stability condition
  on `E × M` invariant under `τ`. Then `(ε × id)_♯σ` is a numerical stability condition on `ℙ¹ × M`.
  - The input is the short exact sequence `0 → 𝒪_{Γ_τ} ⊗ p_2^*𝒪(−D) → 𝒪_Z → 𝒪_Δ → 0`, with
    `D = E[2] × M`, together with §§3.3 and 4.3.
  - By §0.3, `(ε × id)_♯σ` is invariant under every automorphism of `M` that preserves `σ`. It is
    also invariant under permutations of the factors when `M` is a product and `σ` is invariant
    under them.
  - Apply the lemma to the `n` factors of `Eⁿ` in turn, so that `h_♯σ^{B,ω}` is a numerical
    `Sₙ`-invariant stability condition on `(ℙ¹)ⁿ`.
- **The Bayer inequalities on `(ℙ¹)ⁿ`.** `h_♯σ^{B,ω} ⪅ (h_♯σ^{B,ω}) ⊗ L` for every effective line
  bundle `L` on `(ℙ¹)ⁿ`. The route is §§3.3, 4.2 (Lemma 3.3) and 0.3 (Lemma 3.2), as in the proof of
  Li 2026, Theorem 6.3.
- **Li 2026, Proposition 6.2.** An `Sₙ`-invariant stability condition on `(ℙ¹)ⁿ` with `σ ⪅ σ ⊗ L` for
  every effective `L` pushes forward along `s` to a stability condition on `ℙⁿ`, by §§4.3 and 7.2.
- **Li 2026, Theorem 6.3.** `π_♯σ^{B,ω}` is a numerical stability condition on `ℙⁿ`, with
  `Λ = K_num(ℙⁿ)`.
- **Li 2026, Corollary 6.4.** For every `N ≥ 1` there is a numerical stability condition on `ℙⁿ` with:
  - the Bayer property and the Restriction-`N` property for `H` a hyperplane;
  - every `k(p)` in `P(1)`.

  It is `π_♯σ^{B,ω}` for `(B, ω)` given by §6.6 with Restriction-`2N`, since `π^*𝒪(1) ≡ 2H` (§7.2).
- **Skyscrapers are stable.** Every `k(p)` is `π_♯σ^{B,ω}`-stable, so this stability condition is
  geometric. Li uses this through Bridgeland's Lemma 10.1 without stating it. The route:
  - a subobject `A ↪ k(p)` in the abelian category `P(1)` has `π^*A ↪ π^*k(p)` in `P_σ(1)`;
  - `π^*k(p)` is a sheaf of finite length whose Jordan–Hölder factors are skyscrapers (BridgelandStability
    §3.3), so `π^*A` is a sheaf of finite length supported on `π⁻¹(p)`;
  - hence `A` is a sheaf supported at `p`, and additivity of length forces `A = 0` or `A = k(p)`.

*Needs:* §§0.3, 1.2, 3.3, 4.2, 4.3, 6.5, 6.6, 7.2; BridgelandStability §3.3.

## Layer 8: every smooth projective variety

### 8.1 Restriction along an embedding

Prove **Li 2026, Theorem 6.5**. Let `X` be a smooth projective variety and `ι : X ↪ ℙⁿ` a closed
embedding. In this section `n` is the dimension of the ambient `ℙⁿ`, and §§0.1 and 0.4 are applied on
`ℙⁿ`.

- Choose a resolution `0 → F → 𝒪(−a_{n−1})^{m_{n−1}} → ⋯ → 𝒪(−a₁)^{m₁} → 𝒪 → ι_*𝒪_X → 0` with
  `F` coherent and every `a_j ≥ 1`. Such a resolution exists because `ι_*𝒪_X` is a quotient of `𝒪`,
  and each successive kernel is a quotient of a sum of `𝒪(−a)` for `a` large.
- Choose `N` with `jN ≥ a_j` for `1 ≤ j ≤ n − 1`.
- Then `ι^♯σ` is a stability condition on `D(X)`, for `σ` as in Corollary 6.4 with this `N`.

The route checks the hypothesis of §4.1: `φ⁻(ι_*𝒪_X ⊗ E) ≥ θ` for `E ∈ P_σ(θ)` with `θ ∈ (0, 1]`.
Li's text writes this as membership in `P_σ(≤ θ)`; the inequality that is needed, and proved, is the
one stated here.

- The terms `𝒪(−a_j)` are handled by §1.2.
- The term `F[n]` is handled by §0.4 together with the Tor-amplitude bound of §0.1: `E ⊗ F` has
  cohomology in degrees `[−2n + 1, 0]` when `E ∈ P((0, 1])`.

The result is a stability condition with respect to the image of `K_num(X)` under `ι_*` in
`K_num(ℙⁿ)`. Its support property comes from §4.1, which Li does not verify. Every `k(x)` is
`ι^♯σ`-semistable of phase `1`.

**Li's theorem.** For every smooth projective variety `X` over `k`, `D(X)` has a stability condition
with the support property, with respect to a class map factoring through `K_num(X)`.

*Needs:* §§0.1, 0.4, 1.2, 4.1, 7.3; Tau Ceti Serre vanishing on projective space
(`Cohomology/ProjectiveSpace/`).

**Checks.**
- For `X = ℙⁿ` and `ι` the identity, `ι^♯σ = σ`.
- Let `X` be a point and `ι` the inclusion of a point `p`. Then `ι^♯σ` is the stability condition on
  finite-dimensional `k`-vector spaces (BridgelandStability §8.1, over `k`) in which `k` has phase `1`
  and central charge `Z_σ(k(p))`, because `ι_*k = k(p)` lies in `P_σ(1)`.

## Layer 9: worked examples

### 9.1 Elliptic curves

For an elliptic curve `E` over `k`, prove:

- every numerical stability condition is geometric (§6.4);
- the stability conditions with `k(x)` of phase `1` and central charge `Z^{B,ω}` are exactly the
  `σ^{B,ω}` (§6.5);
- these are the `GL2PlusCover`-translates of `σ_E` that fix the phase of `k(x)` (§5.2).

*Needs:* §§5.2, 6.4, 6.5.

### 9.2 The projective line

For `n = 1`, `π = ε : E → ℙ¹`. Prove:

- the heart of `σ^{B,ω}` on `E` is `Coh(E)`;
- the heart of `ε_♯σ^{B,ω}` is `Coh(ℙ¹)`, since `F` lies in it exactly when `ε^*F` is a sheaf, and `ε`
  is flat and surjective;
- its central charge is `Z(F) = −2 deg F + (B + iω) rank F`.

*Needs:* §§6.5, 7.3.

**Checks.**
- On `ℙ¹` with this heart, the Restriction-`N` property holds for every `N`. For `F ∈ P(θ)` with
  `θ ∈ (0, 1]`, `F(N)` is a sheaf, so it lies in `P((0, 1]) ⊂ P((−∞, θ + 1))`.

## Downstream consumers

- A roadmap on families and moduli of stability conditions uses Layers 0, 2, 4 and 8: relative
  stability conditions over a base, and moduli stacks of semistable objects with their good moduli
  spaces.

## Scope and ownership

This roadmap owns:

- **Layer 0.** For smooth projective varieties: essential smallness of `D(X)`, finiteness, Serre duality
  and Tor-amplitude in the forms stated; numerical lattices; the actions of line bundles, translations,
  automorphisms and `Pic⁰` on stability conditions; geometric stability conditions and the
  `n`-dimensional Lemma 10.1.
- **Layer 1.** The comparison relations and the Bayer and Restriction properties.
- **Layer 2.** Polishchuk's extension and transfer of t-structures, constant families of
  t-structures, openness of the heart, and Noetherianity for rational central charges.
- **Layer 3.** Categories with support, the support lemma with the Fourier–Mukai input it needs, and
  invariance under connected groups.
- **Layer 4.** Induced stability conditions along finite morphisms, and isogenies.
- **Layer 5.** Slope stability on curves and Macrì's classification.
- **Layer 6.** Weak stability conditions, the Liu construction, uniqueness, and `σ^{B,ω}` with its
  scaling.
- **Layer 7.** Schubert polynomials, the bimodule filtration and its globalisation, and the
  stability conditions on `ℙⁿ`.
- **Layer 8.** Restriction to subvarieties and Li's existence theorem.
- **Layer 9.** The worked examples.

Not owned here:

- everything in BridgelandStability;
- from SchemeAndStackFoundations: the derived category of coherent sheaves, derived pullback,
  pushforward and tensor, `f^!`, sheaf-level Serre duality, Chern characters and Riemann–Roch;
- from the Tau Ceti library: abelian, dual and Albanese varieties, Picard functors and quotients by
  finite groups;
- freeness over the invariants of reflection groups (Tau Ceti library and
  ReflectionInvariantTheory);
- the Poincaré bundle (AbelianSchemesAndArithmeticModuliPartII).

**Already in the library.** The pinned Tau Ceti implements none of the targets above. It implements
the Tau Ceti suppliers listed under "Exact supplier contracts". The BridgelandStability and
SchemeAndStackFoundations suppliers listed there are targets of those roadmaps.

## Exact supplier contracts

### From BridgelandStability

- `Slicing`, `HNFiltration`, `Slicing.interval`, `phiPlus`, `phiMinus`;
- `PreStabilityCondition`, `StabilityCondition` and the support property;
- the t-structures of a slicing (§1.2);
- stability functions and Proposition 5.3 (§§2.1, 2.3);
- local finiteness and Jordan–Hölder filtrations (§§3.2, 3.3);
- the topology (§4.2) and the deformation theorem (§5.1);
- `GL2PlusCover` and the actions of §6;
- the Happel–Reiten–Smalø tilt (§7.1);
- the worked example on `D(Vect)` (§8.1).

### From SchemeAndStackFoundations

- §2.18: `DQCoh`, `DCoh X`, `derivedPullback` and `derivedPullback_totalDirectImage_adj`, the derived
  tensor product, `projectionFormula`, `torIndependent_baseChange`, compact generation by perfect
  complexes.
- §2.19: the right adjoint `f^!` of pushforward.
- §2.20: `cm_serre_duality`.
- §§5.7–5.8: `chernCharacter`, `kPushforward`, `hirzebruch_riemann_roch`, Grothendieck–Riemann–Roch.

### From AbelianSchemesAndArithmeticModuliPartII

- P2.3: the Poincaré bundle on `A × Â`.

### From Mathlib

- `DerivedCategory`, `Triangulated.TStructure`;
- `HasProjectiveDimensionLE`;
- `MvPolynomial`, `Equiv.Perm`;
- `EssentiallySmall`;
- the scheme API (`AlgebraicGeometry.Scheme`, smooth, flat and finite morphisms).

### From Tau Ceti

Paths are under `TauCeti/` on `main`.

- *Projective schemes* (`AlgebraicGeometry/ProjectiveSpectrum/`): `Scheme.IsProjectiveOver`, Segre
  and finite products, and twisting sheaves; ampleness is in `LineBundle/Ample.lean`.
- *Cohomology of projective space* (`AlgebraicGeometry/Cohomology/ProjectiveSpace/`).
- *Skyscrapers* (`AlgebraicGeometry/Modules/Skyscraper.lean`): `Scheme.skyscraperResidueField`.
- *Abelian varieties and elliptic curves* (`AlgebraicGeometry/AbelianVariety/`,
  `AlgebraicGeometry/EllipticCurve/Scheme/`): `AbelianVariety`, products, `AbelianVariety.IsIsogeny`,
  translations, the Albanese variety (`AbelianVariety/Albanese.lean`), multiplication by `n`, and
  `Pic⁰` of an elliptic curve.
- *Picard functors* (`AlgebraicGeometry/PicardFunctor/PicZero/`).
- *Finite quotients* (`AlgebraicGeometry/Quotient/FiniteGroup/`): `TauCeti.InvariantQuotient.quotient`.
- *Lattice Harder–Narasimhan* (`Order/HarderNarasimhan/Basic.lean`): `TauCeti.RankDegree`.
- *Curve Riemann–Roch* (`AlgebraicGeometry/WeilDivisor/Scheme/RiemannRoch/`).
- *Invariant theory* (`RepresentationTheory/SymmetricAlgebra/` and `RingTheory/MvPolynomial/Symmetric/`):
  Chevalley–Shephard–Todd, and freeness over invariants.

## Beyond this roadmap

*This section is a roadmap for future roadmaps. Contributors must not implement anything in it
under this roadmap.*

- **Families and moduli.** These include:
  - stability conditions over a base, in the sense of Bayer–Lahoz–Macrì–Nuer–Perry–Stellari;
  - the stability conditions on projective families of Li–Liu–Liu–Macrì–Perry–Stellari–Zhao, and
    their proper relative moduli spaces of semistable objects;
  - moduli stacks of objects in `D(X)`, and their good moduli spaces.
- **Surfaces through the Bogomolov–Gieseker inequality.** This is the classical route to stability
  conditions on surfaces, and the starting point for threefolds. It covers:
  - slope and Gieseker stability of sheaves on surfaces;
  - the Bogomolov–Gieseker inequality;
  - tilt stability and the stability conditions `σ_{β,ω}` of Bridgeland and Arcara–Bertram;
  - Bridgeland's distinguished component for K3 surfaces.
- **The numerical Grothendieck group in general.** That `K_num(X)` is free of finite rank for every
  smooth projective `X`. This needs a cycle class map, and the roadmap does not use it.
- **Stokes data and wall-crossing**, as in BridgelandStability.

## Provenance

The roadmap author's repository
[derived-alg-geo-lean](https://github.com/chris-dare-dev/derived-alg-geo-lean) (MIT/Apache-2.0)
contains partial formalizations of stability on varieties
(`DerivedAlgGeo/AlgebraicGeometry/Stability/` and `DerivedAlgGeo/AlgebraicGeometry/DerivedCategory/Stability/`)
and of families (`DerivedAlgGeo/Development/StabilityCondition/Families/`). It does not formalize the
route of this roadmap, and is cited as a source only.

## References

- Chunyi Li, [*A remark on stability conditions on smooth projective
  varieties*](https://arxiv.org/abs/2601.22994) (2026): Theorem 1.1, Definitions 1.5, 2.1 and 3.1,
  Lemmas 2.2, 2.3, 3.2 and 3.3, Proposition 3.4 with its footnote, Lemma 4.1, (4.2), Corollary 4.2,
  Theorems 5.1 and 5.2, (5.6), Lemma 5.3, Proposition 5.4, Lemma 6.1, Proposition 6.2, Theorem 6.3,
  Corollary 6.4, Theorem 6.5 and (6.6).
- Chunyi Li, [*A real reduction of the manifold of Bridgeland stability
  conditions*](https://arxiv.org/abs/2506.21995) (2025): Lemma 4.11 and Proposition 6.4.
- Chunyi Li, Emanuele Macrì, Alexander Perry, Paolo Stellari and Xiaolei Zhao, [*Stability conditions
  on products of curves and Hilbert schemes of surfaces*](https://arxiv.org/abs/2512.14207) (2025):
  Theorem 1.1, Corollary 1.2, Lemmas 2.14–2.15, Examples 2.21–2.22, Theorem 2.23, Remark 2.24, §3
  (Propositions 3.1 and 3.5, Lemmas 3.3 and 3.9, Remark 3.8, Theorem 3.11), Remark 2.25, Theorem 4.1, (4.6),
  Lemmas 4.3–4.4, (4.11) and Theorem 4.5.
- Yucheng Liu, [*Stability conditions on product varieties*](https://arxiv.org/abs/1907.09326),
  Journal für die reine und angewandte Mathematik 770 (2021), 135–157: §3 (Theorem 3.3,
  Lemma 3.8, Proposition 3.10, Corollary 3.11, Lemma 3.12, Propositions 3.13–3.14), Lemmas 4.2–4.3,
  Remark 4.5, Proposition 4.6, Theorem 4.7, Lemmas 5.5–5.7, Remark 5.8, Theorem 5.9.
- Arend Bayer and Emanuele Macrì, [*Projectivity and birational geometry of Bridgeland moduli
  spaces*](https://arxiv.org/abs/1203.4613), Journal of the AMS 27 (2014): Positivity Lemma 3.3.
- Arend Bayer, Emanuele Macrì and Paolo Stellari, [*The space of stability conditions on abelian
  threefolds, and on some Calabi-Yau threefolds*](https://arxiv.org/abs/1410.1585), Inventiones
  Mathematicae 206 (2016): Lemma A.6.
- Lie Fu, Chunyi Li and Xiaolei Zhao, [*Stability manifolds of varieties with finite Albanese
  morphisms*](https://arxiv.org/abs/2103.07728), Transactions of the AMS 375 (2022), 5669–5690:
  Theorems 1.1 and 2.13, Proposition 2.9, Lemmas 2.11, 2.12 and 2.14.
- Alexander Polishchuk, [*Constant families of t-structures on derived categories of coherent
  sheaves*](https://arxiv.org/abs/math/0606013), Moscow Mathematical Journal 7 (2007), 109–134:
  Lemma 2.1.1, Theorem 2.1.2, Proposition 2.2.1, Corollary 2.2.2, Proposition 2.3.7, Theorem 3.3.6,
  Theorem 3.5.1.
- Alexander Polishchuk, *Abelian varieties, theta functions and the Fourier transform*, Cambridge
  Tracts in Mathematics 153 (2003): Proposition 11.8.
- Dan Abramovich and Alexander Polishchuk, *Sheaves of t-structures and valuative criteria for stable
  complexes*, Journal für die reine und angewandte Mathematik 590 (2006), 89–130: Corollaries 3.1.3
  and 3.3.3, Proposition 5.0.1.
- Emanuele Macrì, [*Stability conditions on curves*](https://arxiv.org/abs/0705.3794), Mathematical
  Research Letters 14 (2007): Lemma 2.6, Theorem 2.7 and its proof.
- Tom Bridgeland, [*Stability conditions on triangulated
  categories*](https://arxiv.org/abs/math/0212237), Annals of Mathematics 166 (2007): Example 5.4,
  Theorem 9.1.
- Tom Bridgeland, [*Stability conditions on K3 surfaces*](https://arxiv.org/abs/math/0307164), Duke
  Mathematical Journal 141 (2008): Lemma 10.1.
- F. Haiden and B. Sung, [arXiv:2410.08028](https://arxiv.org/abs/2410.08028), as cited by
  Li–Macrì–Perry–Stellari–Zhao: Lemma 7.5.
- I. G. Macdonald, *Notes on Schubert polynomials*, Publications du LaCIM 6 (1991): (6.1), (6.3) and
  (6.4).
- Yiran Cheng, [*A note on stability conditions on projective
  spaces*](https://arxiv.org/abs/2607.05344) (2026). It gives an alternative route to Layer 7
  through equivariant derived categories, which is not followed here.
