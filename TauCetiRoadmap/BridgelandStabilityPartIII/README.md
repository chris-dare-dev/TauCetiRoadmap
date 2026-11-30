# Roadmap: Bridgeland stability conditions in families and their moduli

**Summary.** Let `π : X → S` be a flat projective morphism over a Noetherian base `S` of
characteristic zero, for instance a family of smooth projective varieties over a variety over `ℚ`.
A *stability condition over `S`* (Bayer, Lahoz, Macrì, Nuer, Perry and Stellari) is a numerical
stability condition on every fibre, at every point of `S`, closed or not, such that the following
hold:

- central charges are locally constant in families of objects;
- the locus where an object of a family is geometrically stable is open;
- over every Dedekind scheme essentially of finite type over `S`, the fibrewise stability
  conditions glue to a Harder–Narasimhan structure;
- one quadratic form gives the support property on every fibre;
- the stable objects of each class form a bounded family.

The roadmap has two headline theorems.

- **Moduli** (Bayer–Lahoz–Macrì–Nuer–Perry–Stellari). Fix a stability condition over `S`, a class
  and a phase. The semistable objects of that class and phase form an algebraic stack of finite type
  over `S`, universally closed over `S`. When every semistable object of that class and phase is
  geometrically stable, the stack is a `𝔾_m`-gerbe over an algebraic space proper over `S`.
- **Existence** (Li, Liu, Liu, Macrì, Perry, Stellari and Zhao). For a base `S` as above, every
  smooth projective family `X → S` with a relatively ample class carries stability conditions over
  `S`. They are geometric on
  every fibre.

Together these give, for every smooth projective family, relative moduli stacks of semistable objects
that are of finite type and universally closed over the base.

The roadmap builds on BridgelandStability (slicings, the support property, the deformation theorem
and tilting), and on BridgelandStabilityPartII. From BridgelandStabilityPartII it takes:

- induced stability conditions along finite morphisms;
- constant families of t-structures;
- the stability conditions on products of elliptic curves and on `ℙⁿ`.

From SchemeAndStackFoundations it uses algebraic stacks and their properties, derived categories of
schemes and their base change, deformation theory, Grothendieck existence and Noetherian
approximation. From AlgebraicModuliForArithmeticGeometry it uses Artin's criterion for algebraic
stacks, semicontinuity for perfect complexes and uniform regularity bounds. From the Tau Ceti library
it uses stacks in groupoids, the valuative criterion for stacks, derived categories of
quasi-coherent sheaves and discrete valuation rings.

The layers are:

- **Layer 0:** the setup.
- **Layer 1:** Lieblich's algebraic stack of complexes, and relative Hom spaces.
- **Layer 2:** local t-structures over a base.
- **Layer 3:** flatness, boundedness, Quot spaces and valuative criteria.
- **Layer 4:** stability conditions over fields of characteristic zero, which need not be
  algebraically closed.
- **Layer 5:** Harder–Narasimhan structures over Dedekind schemes.
- **Layer 6:** stability conditions over a base, and the deformation theorem over a base.
- **Layer 7:** the moduli theorem.
- **Layer 8:** the existence theorem for smooth projective families.
- **Layer 9:** worked examples.

## How to read the build

Each section names the objects it fixes and the facts later sections use, then lists targets
introduced by "Define", "Construct" or "Prove". Layers are in build order. Each *Needs:* line names
the inputs of the statement and of the route sketched.

Where a source is brief, the roadmap makes the missing step a target of its own:

- the construction of stability conditions over non-closed fields (§4.2);
- the relative King argument on `(ℙ¹_S)ⁿ` (§8.2);
- the descent argument for relative pushforward (§8.3).

`Suggested.lean` prototypes fibrewise collections of stability conditions, with a common central
charge and the uniform support property. The geometric layers need algebraic stacks and derived
categories of schemes, which are not at the pins.

## Conventions

These choices are part of the specification. The conventions of BridgelandStability and
BridgelandStabilityPartII are in force.

1. **The base.** `S` is a Noetherian Nagata scheme of finite Krull dimension that is quasi-projective
   over a Noetherian affine scheme (Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, Main Setup in §2; Li et
   al., Setup 8.1). `S` has characteristic zero: every residue field contains `ℚ`.
   - Some of the cited results hold without the characteristic hypothesis, but the roadmap states
     every theorem in characteristic zero.
   - A *Dedekind scheme* is an integral regular Noetherian scheme of dimension one.
2. **The family.** `π : X → S` is flat and projective. In Layer 8, `π` is moreover smooth. `H` is the
   class of a `π`-ample line bundle.
3. **Base change.**
   - For `T → S`, `X_T = X ×_S T`. `D(X_T)` is the bounded derived category of coherent sheaves on
     `X_T`, and `D_perf` and `D_qc` are as in SchemeAndStackFoundations §2.18.
   - For a point `t ∈ T`, `E_t` is the derived restriction of `E` to the fibre `X_t` over the residue
     field `κ(t)`.
4. **Relatively perfect objects.**
   - `E ∈ D_qc(X_T)` is *`T`-perfect* if, locally on `X_T`, it is quasi-isomorphic to a bounded
     complex of `T`-flat quasi-coherent modules of finite presentation (Lieblich, Definition 2.1.1).
   - A `T`-perfect `E` is *universally gluable* if `Rπ_{T*} RHom(E, E)` lies in `D^{≥0}` after every
     base change (Lieblich, Definition 2.1.8).
5. **Numerical lattices over `S`** (Bayer–Lahoz–Macrì–Nuer–Perry–Stellari).
   - `K_num(X/S)` is the relative numerical Grothendieck group of Definition 21.1. It is the quotient
     of `⊕_{s ∈ S} K_num(D(X_s))` by the saturation of the relations identifying the classes of the
     fibres of a `T`-perfect family over a connected `T`.
   - `N(X/S)` is its quotient by the kernel of the Euler pairing with perfect objects
     (Proposition/Definition 21.5).
   - A *relative Mukai homomorphism* is an additive `v : K_num(X/S) → Λ` with `Λ` free of finite rank
     (Definition 21.3). For each point `s`, it induces a numerical class map `v_s` on `D(X_s)`.
6. **Fields.** For a field `K` of characteristic zero, `K̄` is a fixed algebraic closure.
   BridgelandStabilityPartII applies over `K̄`, and Layer 4 brings its results down to `K`.
7. **Stacks.** Algebraic stacks, their morphisms and their properties are those of
   SchemeAndStackFoundations §§1.18–1.20. In particular, "finite type", "universally closed" and
   "existence part of the valuative criterion" are `QuasiCompactStack`, `UniversallyClosedStack` and
   `IsProperStack.ofDVRLifting` there.

## Layer 0: setup

### 0.1 Base change of derived categories

For `T → S`, prove the following.

- Derived pullback `D(X) → D(X_T)` exists on `S`-perfect objects, and on all bounded coherent objects
  when `T → S` is flat.
- The projection formula, and Tor-independent base change for `X_T → X` and `X_T → T`.
- A `T`-perfect `E` has `E_t ∈ D(X_t)` for every `t`.
- For `T`-perfect `E` and `F`, the function `t ↦ dim Ext^i(E_t, F_t)` is upper semicontinuous.

*Needs:* SchemeAndStackFoundations §2.18 (`derivedPullback`, `torIndependent_baseChange`,
`projectionFormula`); AlgebraicModuliForArithmeticGeometry §7.2 (`fibre_betti_semicontinuity`);
EnhancedDerivedSheaves E1.8 (`cohomologyBaseChange`).

### 0.2 Relative numerical lattices

Define `K_num(X/S)`, `N(X/S)` and relative Mukai homomorphisms (Convention 5). Prove:

- a `T`-perfect `E` on `X_T`, with `T` connected, has a well-defined class in `K_num(X/S)` (Definition
  21.1). The relations may be taken over morphisms of finite type from connected affine schemes
  (Remark 21.2);
- the Euler pairing descends, so `N(X/S)` is defined (Proposition/Definition 21.5). The roadmap does
  not use finiteness of the rank of `N(X/S)`: every lattice it uses is given explicitly.

*Needs:* §0.1.

## Layer 1: the stack of complexes

### 1.1 Relatively perfect and universally gluable complexes

Define `T`-perfect and universally gluable objects (Convention 4). Prove:

- **Lieblich, Proposition 2.1.9.** When `X → S` is proper, flat and of finite presentation over a
  locally Noetherian base, universal gluability holds exactly when `Ext^i(E_t, E_t) = 0` for every
  geometric point `t` and every `i < 0`.
- **Lieblich, Proposition 2.1.10.** Universally gluable `T`-perfect objects form an fpqc stack
  `𝒟_pug(X/S)` over `S`.
- **Lieblich, Proposition 2.2.1.** This stack preserves limits.

*Needs:* §0.1; SchemeAndStackFoundations §§0.9, 1.18; Tau Ceti `StackInGroupoids`.

### 1.2 Relative Hom spaces

Prove Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, Lemma 8.9. Let `X → S` be flat, proper and of finite
presentation, `E` pseudo-coherent and `F` `S`-perfect.

- There are a scheme `B`, affine and of finite presentation over `S`, and `ξ ∈ Hom(E_B, F_B)` that
  realizes every morphism `E_{s̄} → F_{s̄}` on every geometric fibre.
- If moreover `Ext^i(E_s, F_s) = 0` for every `s` and every `i < 0`, then the functor
  `T ↦ Hom(E_T, F_T)` is representable by a scheme affine and of finite presentation over `S`.

These Hom spaces feed the Quot spaces of §3.3, the boundedness of extensions of §3.1, separatedness
in §7.2 and the descent stack of §8.3.

*Needs:* §1.1; SchemeAndStackFoundations §2.18.

### 1.3 Deformation theory and algebraicity

Prove:

- **Lieblich, Theorem 3.1.1.** Deformations of a universally gluable `E₀` across a square-zero
  extension with ideal `I`:
  - are obstructed in `Ext²(E₀, E₀ ⊗ I)`;
  - form a pseudo-torsor under `Ext¹(E₀, E₀ ⊗ I)`;
  - have infinitesimal automorphisms `Ext⁰(E₀, E₀ ⊗ I)`.
- **Schlessinger's conditions** (Lieblich, Proposition 3.5.1).
- **Grothendieck existence for complexes** (Lieblich, Proposition 3.6.1 and Corollary 3.6.5).
- **Constructibility of the Ext modules** (Lieblich, Lemma 4.1.1).
- **Lieblich, Theorem 4.2.1.** For `X → S` flat, proper and of finite presentation, `𝒟_pug(X/S)` is
  an algebraic stack, locally of finite presentation and locally quasi-separated over `S`. The route:
  by limit preservation (Proposition 2.2.1) and Noetherian approximation, reduce to `S` of finite
  type over `ℤ`, whose local rings are G-rings; apply Artin's criterion `artin_stack_criterion`
  (AlgebraicModuliForArithmeticGeometry §7.1), fed by the items above; local quasi-separation is
  Lieblich, Corollary 2.2.6.
- **Simple objects** (Lieblich, Lemma 4.3.2 and Corollary 4.3.3). Objects with `End(E_t) = κ(t)` on
  geometric fibres form an open substack, and this substack is a `𝔾_m`-gerbe over an algebraic space.

*Needs:* §§1.1, 1.2; SchemeAndStackFoundations §§1.19–1.20, 4.3–4.5, 4.10;
AlgebraicModuliForArithmeticGeometry §7.1 (`artin_stack_criterion`, `openness_of_versality`).

## Layer 2: local t-structures over a base

### 2.1 Local t-structures

Define, for a bounded t-structure on `D(X)` (Bayer–Lahoz–Macrì–Nuer–Perry–Stellari):

- *`S`-local* (Definition 4.10): for every quasi-compact open `U ⊂ S` there is a t-structure on
  `D(X_U)` that makes restriction t-exact;
- *Noetherian locally on `S`* and *tilted-Noetherian locally on `S`* (Definition 4.14);
- *essentially perfect* ring maps (Definition 5.4).

Prove Theorem 4.13. If `S` has an ample line bundle `L`, a bounded t-structure is `S`-local exactly
when `− ⊗ π^*L` is left t-exact. If `S` is affine, every bounded t-structure is `S`-local.

*Needs:* BridgelandStability §1.1; BridgelandStabilityPartII §2.1.

### 2.2 Base change of local t-structures

Prove:

- **Theorem 5.3.** Let `T → S` have `T` quasi-compact with affine diagonal. Then the `S`-local
  t-structure induces a t-structure on `D_qc(X_T)`. It is generated under extensions and colimits for
  affine `T`, and fpqc-local in general.
- **Theorem 5.6.** For a finite perfect `T → S`, the t-structure on `D(X_T)` is induced.
- **Theorem 5.7.** Take a bounded `S`-local t-structure that is tilted-Noetherian locally on `S`, and
  an essentially perfect `T → S`. Then `D(X_T)` carries a bounded `T`-local tilted-Noetherian
  t-structure, and:
  - Noetherianity is preserved;
  - pullback along `X_{T'} → X_T` is right t-exact, and t-exact for flat maps;
  - pushforward along finite maps is t-exact.
- **Corollary 5.8.** If moreover `S` is regular of finite Krull dimension, every fibre `D(X_s)`
  carries the induced bounded t-structure. If `S` is also irreducible, base change to the generic
  fibre is t-exact.
- **Proposition 5.9.** Base change along a field extension carries a bounded tilted-Noetherian
  t-structure on a Noetherian scheme of finite Krull dimension over a field to one on its base change.

This generalizes the constant family of BridgelandStabilityPartII §2.2, and agrees with it for
`X = M × S` with `S` smooth projective over an algebraically closed field.

*Needs:* §§0.1, 2.1; BridgelandStabilityPartII §§2.1–2.2.

### 2.3 Flat, torsion and torsion-free objects

Define the following (Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, §6):

- `T`-flat objects (Definition 6.1): heart objects whose restriction to every fibre lies in the
  fibre's heart;
- `S`-torsion and `S`-torsion-free objects (Definitions 6.3 and 6.5);
- `C`-torsion theories over a Dedekind scheme `C` (Definition 6.15).

Prove the results of §6 used later: flatness is local on `T`, it is preserved by base change, and
over a Dedekind scheme it is equivalent to torsion-freeness.

*Needs:* §2.2.

## Layer 3: flatness, boundedness and valuative criteria

### 3.1 Moduli of objects

Prove Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, Proposition 9.2. The universally gluable `T`-perfect
objects of `D(X)` with the Layer 2 data form an open substack of `𝒟_pug(X/S)`, which is an algebraic
stack locally of finite presentation.

Define bounded subfunctors (Definition 9.4). Prove:

- **Lemma 9.5:** an open bounded substack is of finite type;
- **Lemma 9.6:** extensions of bounded families are bounded, using §1.2;
- **Lemma 9.8:** the simple locus is a `𝔾_m`-gerbe over its coarse space.

*Needs:* §§1.2, 1.3, 2.3.

### 3.2 Fibrewise t-structures and openness of flatness

Define the following (Definitions 10.1, 10.2, 10.4 and 10.10):

- fibrewise collections of t-structures;
- flatness with respect to a fibrewise collection;
- universal openness of flatness;
- integrability over `T`.

Prove Lemma 11.2: under universal openness of flatness, the flat locus is open in `𝒟_pug`.

*Needs:* §§2.3, 3.1.

### 3.3 Quot spaces and valuative criteria

Prove:

- **Proposition 11.6.** For a `T`-flat `E`, the functor of flat quotients `Quot_S(E)` is an algebraic
  space locally of finite presentation over `S`. The route goes through `𝒟_pug` and §1.2.
- **Proposition 11.11 and Lemma 11.12.** The valuative criterion for `Quot` holds over a discrete
  valuation ring along which the t-structure integrates with a torsion theory.
- **Lemma 11.21.** A morphism of finite type to a Nagata base that satisfies the strong existence part
  of the valuative criterion, over discrete valuation rings essentially of finite type, is
  universally closed. Prove it for algebraic stacks of finite type over `S`, the form §7.2 uses.

*Needs:* §§1.2, 3.1, 3.2; SchemeAndStackFoundations §1.20 (`IsProperStack.ofDVRLifting`); Tau Ceti
`StackInGroupoids.Hom.DVRLiftingAfterExtension`; Mathlib `DiscreteValuationRing`.

## Layer 4: stability over fields of characteristic zero

### 4.1 Field extensions

For a field `K` of characteristic zero and a projective `K`-scheme `Y`, prove:

- **Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, Theorem 12.17**, with Proposition/Definition 12.15 and
  Lemma 12.7. A numerical stability condition on `D(Y)` base-changes along every field extension
  `L/K` to a numerical stability condition on `D(Y_L)`. An object is semistable exactly when its
  base change is.
- **Geometric stability** (Definition 12.18). An object is geometrically stable when its base change to
  `K̄` is stable.
- **Li et al., Lemma 3.10.** Pullback and pushforward along finite morphisms, in the sense of
  BridgelandStabilityPartII Convention 8, commute with base change along field extensions.

*Needs:* §2.2; BridgelandStability §2.3.

### 4.2 Induced stability conditions over an arbitrary field

Let `K` be a field, `f : X → Y` a finite morphism of Noetherian `K`-schemes. Prove directly over `K`:

- **Li et al., Proposition 3.3 (pullback).** If `P` is a slicing of `D(Y)` with
  `f_*𝒪_X ⊗ P(φ) ⊂ P(≥ φ)` for every `φ`, then `f^♯P` is a slicing of `D(X)`; it is `S`-local when
  `P` is, for `X, Y` over `S` as in Convention 1. If `σ = (Z, P)` is a stability condition with
  respect to `(Λ, v)`, then `f^♯σ` is one with respect to `(Λ, v ∘ f_*)`.
- **Li et al., Proposition 3.8 (pushforward).** If `f` is proper and faithfully flat with relative
  dualizing complex `ω•_f ∈ D_perf(X)`, and `P` is a slicing of `D(X)` with
  `f^*f_*P(φ) ⊂ P(≤ φ)`, then `f_♯P` is a slicing of `D(Y)`, `S`-local when `P` is, and likewise for
  stability conditions with respect to `(Λ, v ∘ f^*)`.
- **Li et al., Lemma 3.10.** Both constructions commute with base change along field extensions, and
  the hypotheses may be checked after base change to `K̄` (Theorem 12.17).

These generalize BridgelandStabilityPartII §§4.1–4.2, and agree with them for smooth projective
varieties over an algebraically closed field of characteristic zero.

*Needs:* §§2.2, 4.1; BridgelandStabilityPartII §2.1; SchemeAndStackFoundations §2.19 (`ω•_f`).

### 4.3 The stability conditions over an arbitrary field of characteristic zero

Let `K` be a field of characteristic zero and `E` an elliptic curve over `K`. Prove, by base change to
`K̄` and the results there:

- **Li et al., Theorem 4.2 and Proposition 4.5.** For `(a, b) ∈ ℝ_{>0} × ℝ` there is a stability
  condition `σ^{a,b}` on `D(Eⁿ)` with respect to `(Λₙ, vₙ)` (BridgelandStabilityPartII §6.1), with
  central charge `−∫ e^{−(b + ia)H} ch` and every `k(p)` of phase `1`. Over `K̄` it is
  BridgelandStabilityPartII's `σ^{B,ω}` with `(B, ω) = (b, a)`, extended from rational to real
  parameters by the deformation theorem and the scaling laws of BridgelandStabilityPartII §6.6.
- **Independence of `E`.** The stability conditions on `(ℙ¹_K)ⁿ` and `ℙⁿ_K` obtained below do not
  depend on the choice of `E` over `K`: over `K̄` they are determined by their central charge and the
  phase of a skyscraper sheaf (BridgelandStabilityPartII §6.4, applied on `Eⁿ`, and §§4.1–4.2 here).
- **Li et al., Lemma 4.8 and Proposition 4.10.** For fixed `m₀` there is `a₀(m₀)` with
  `P^{a,b} ≺ P^{a,b} ⊗ L[1]` for `a > a₀` and every `L` of numerical class `−m₀H`; and, for
  `(n₀ − 1)/n₀ · r₀ < b₀ < r₀`, there is `a₀(n₀, r₀, b₀)` controlling the phases of line bundles
  for `0 < a < a₀`.
- **On `(ℙ¹)ⁿ` (Li et al., Proposition 5.1, (5.2), Proposition 5.2).** With `h = εⁿ`,
  `σ^{a,b}_{(ℙ¹)ⁿ} := 2⁻ⁿ · h_♯σ^{2a,2b}` is a numerical stability condition, and
  `P ⪯ P ⊗ 𝒪(a₁, …, aₙ)` for `aᵢ ≥ 0`. For `(n − 1)/n < b₀ < 1` and `0 < a < a(n, b₀)`, the objects
  `𝒪[n − 1]` and `𝒪(I_k)[n − k]` lie in its heart.
- **On `ℙⁿ` (Li et al., Theorem 5.6, (5.4), Lemma 5.8, Proposition B.6).** `(ℙ¹)ⁿ → ℙⁿ` has the
  filtration property over every field. With `g = s ∘ h`, `σ^{a,b}_{ℙⁿ} := (2ⁿ n!)⁻¹ · g_♯σ^{2a,2b}`
  is a numerical stability condition with `P ⪯ P ⊗ 𝒪(1)`, and for fixed `m₀` there is `a₀(m₀)` with
  `P^{a,b}_{ℙⁿ} ≺ P^{a,b}_{ℙⁿ} ⊗ 𝒪(−m₀)[1]` for `a > a₀`.
- **On `X` (Li et al., Theorem 6.2).** For a projective `K`-scheme `X` with `ι : X ↪ ℙⁿ`, there is
  `a₀`, depending only on the Hilbert polynomial of `X` in `ℙⁿ`, such that for `a > a₀`,
  `ι^♯σ^{a,b}_{ℙⁿ}` is a stability condition with respect to the image lattice of `v ∘ ι_*`. The route
  is the minimal free resolution of `ι_*𝒪_X` on `ℙⁿ`, whose shifts `𝒪(−j)` in homological degree `i`
  satisfy `j ≤ m₀ i` for `m₀` bounded by the Castelnuovo–Mumford regularity of `ι_*𝒪_X`, together
  with Lemma 5.8. Prove that regularity bounds these degrees, and that regularity is bounded in terms
  of the Hilbert polynomial (AlgebraicModuliForArithmeticGeometry §1.5, `familyRegularity` and
  `familyHilbertPolynomials`).
- **Li et al., Theorem 6.8.** For two embeddings with `c₁(ιᵢ^*𝒪(1)) = mᵢ H_X`, the resulting
  stability conditions lie in one connected component `Stab†_{H_X}(D(X))`.

For smooth projective `X` over an algebraically closed `K`, these agree with the constructions of
BridgelandStabilityPartII §§7.3 and 8.1 at the corresponding parameters.

*Needs:* §§4.1, 4.2; BridgelandStability §§5.1, 6.2; BridgelandStabilityPartII §§6.1, 6.4–6.6, 7.2;
AlgebraicModuliForArithmeticGeometry §1.5.

## Layer 5: Harder–Narasimhan structures over a Dedekind scheme

### 5.1 HN structures and stability functions over `C`

Let `C → S` be a Dedekind scheme with generic point `η` and `K = κ(η)`. Define the following
(Bayer–Lahoz–Macrì–Nuer–Perry–Stellari).

- *Central charges over `C`* (Definition 13.1): a pair `(Z_K, Z_{C-tor})`, on the generic fibre and
  on `C`-torsion objects, compatible in the sense of that definition.
- *HN structures over `C`* (Definition 13.3): a slicing of `D(X_C)` that is local over `C` and
  compatible with the central charge.
- *Stability functions over `C` with the HN property* (Definitions 13.5 and 13.10).

Prove:

- **Proposition 13.14.** An HN structure over `C` is equivalent to a bounded `C`-local heart together
  with a stability function over `C` that has the HN property.
- **Lemmas 13.11 and 13.12.** For `C`-torsion-free objects, semistability over `C` is semistability
  on every fibre.

*Needs:* §§2.2, 2.3, 4.1; BridgelandStability §2.3.

### 5.2 Weak stability, tilting and torsion theories

Prove the following.

- **Weak HN structures.** Define weak stability functions over `C` and weak HN structures (§14 and
  Definition 15.1). Use the weak stability conditions of BridgelandStabilityPartII §6.2, following
  Piyaratne–Toda. Define the tilting property (Definition 14.12). Prove that tilting a weak HN
  structure gives a weak HN structure (§19).
- **Theorem 17.1.** Let `A_C` be the heart of a `C`-local t-structure such that:
  - `A_C` universally satisfies openness of flatness;
  - for every closed point `p ∈ C` there is a weak stability condition `(A_p, Z_p)`, in the weak case
    with `A⁰_p ⊂ A_p` a Noetherian torsion subcategory.

  Then `A_C` has a `C`-torsion theory.
- **Proposition 17.6.** A (weak) HN structure has a `C`-torsion theory exactly when its `C`-local
  heart does.

*Needs:* §§3.2, 5.1; BridgelandStability §7.1; BridgelandStabilityPartII §6.2.

### 5.3 Langton–Maruyama reduction and HN structures from fibres

Let `(Z_K, Z_{C-tor})` be a (weak) stability function on `A_C` over `C`. Its conditions are:

- **(0)** compatibility of central charges along Dedekind schemes `D → C` that are dominant and
  essentially of finite type, as in Theorem 16.1;
- **(1)** `A_C` universally satisfies openness of flatness;
- **(2)** `(A_{C-tor}, Z_{C-tor})` is a (weak) stability condition on `D_{C-tor}`;
- **(3)** in the weak case, `(A_{C-tor}, Z_{C-tor})` has the tilting property.

Prove:

- **Theorem 16.1 (Langton–Maruyama).** Assume (0)–(3). Let `E ∈ A_C` be `C`-flat with `E_K`
  `Z_K`-semistable. Suppose that, at a closed point `p`, `i_{p*}E_p` has a destabilizing quotient.
  Then `E` has a subobject `E'` with `E/E'` `C`-torsion supported over `p`, such that `i_{p*}E'_p`
  has no destabilizing quotient (with the slope inequalities of the theorem). The route is the
  elementary modifications of Abramovich–Polishchuk, Definition 4.2.1 and Lemmas 4.2.2–4.2.4.
- **Corollary 16.5.** Assume moreover that `A_C` has a `C`-torsion theory, that `(A_K, Z_K)` has the
  HN property, and that generic openness of semistability holds (Definition 16.3). Then
  `(Z_K, Z_{C-tor})` has the HN property over `C`.
- **Theorem 18.7.** Let `A_C` be a `C`-local heart that universally satisfies openness of flatness.
  Fix `Z : Λ → ℂ`, a quadratic form `Q` on `Λ_ℝ`, and a Mukai homomorphism `(v_K, v_{C-tor})`
  (Definition 18.1) whose induced pair satisfies (0). Then `(A_C, Z ∘ v_K, Z ∘ v_{C-tor})` is an HN
  structure, with a `C`-torsion theory and the support property for `Q` (Definition 18.5), exactly
  when:
  - (1) each `(A_c, Z ∘ v_c)` is a pre-stability condition on `D(X_c)`, for every point `c ∈ C`;
  - (2) all of them satisfy the support property for `Q`;
  - (3) generic openness of semistability holds.

  In the weak case, (1)–(3) together with the tilting property on fibres give a weak HN structure.

*Needs:* §§3.3, 5.1, 5.2.

## Layer 6: stability conditions over a base

### 6.1 Flat families of fibrewise stability conditions

Let `σ = (σ_s)` be a collection of numerical stability conditions on `D(X_s)`, at every point
`s ∈ S`. Define the following conditions (Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, Definitions 20.1 and
20.5).

1. *Universally locally constant central charges.* For every `T → S` and every `T`-perfect `E`, the
   function `t ↦ Z_t(E_t)` is locally constant.
2. *Universal openness of geometric stability.* For every `T`-perfect `E`, the set of `t` where `E_t`
   is geometrically `σ_t`-stable is open.
3. *Integrability.* `σ` integrates to an HN structure over every Dedekind scheme essentially of finite
   type over `S`.

`σ` is a *flat family of fibrewise stability conditions* when it satisfies all three. The
`FiberwiseStability` of `Suggested.lean` is the fibrewise data alone. Prove:

- **Proposition 20.8.** A flat family satisfies universal openness of lying in `P(I)`, and hence
  openness of flatness.
- **Corollary 20.10.** Every heart `A_C` has a `C`-torsion theory.
- **Lemmas 20.3, 20.4 and 20.9.**
- **Proposition 20.11.** Let `X = X₀ × S` with `X₀` projective over a field `k` and `S` of finite type over `k`, and `S`
  connected with a `k`-point. Then every flat family of fibrewise stability conditions is the product
  family of a stability condition on `X₀`.

*Needs:* §§3.2, 5.3.

### 6.2 Stability conditions over `S`

Define the moduli functors (Definition 21.11): `M^st_σ(v)`, `M_σ(v, φ)` and `P_σ(I; v)`, of
`T`-perfect families of geometrically stable objects, of semistable objects, and of `P(I)`-objects of
class `v`. Prove Lemma 21.12: these functors are open in `𝒟_pug(X/S)`.

Define the following.

- **Boundedness** (Definition 21.13): `M^st_σ(v)` is bounded for every `v ∈ Λ`.
- **Stability condition over `S` with respect to `Λ`** (Definition 21.15; Li et al., Definition 8.17):
  a flat family of fibrewise stability conditions, with class maps factoring through a relative
  Mukai homomorphism `v` and one central charge `Z : Λ → ℂ`, so that `Z_s = Z ∘ v_s` for every `s`,
  such that:
  - boundedness holds;
  - the *uniform support property* holds: there is a quadratic form `Q` on `Λ_ℝ`, negative definite
    on `ker Z`, with `Q(v(E)) ≥ 0` for every `σ_s`-semistable `E` at every `s`.

Write `Stab_Λ(D(X)/S)` for the set of stability conditions over `S` with respect to `Λ`.

*Needs:* §§0.2, 3.1, 6.1.

### 6.3 Finiteness

Prove the following.

- **Lemma 21.20.** For `|I| < 1`, `P_σ(I; v)` is bounded and of finite type. In particular
  `M_σ(v, φ)` is of finite type.
  - The finiteness input is Remark 12.3: the support property leaves finitely many classes with
    `|Z(v)| < C` and `Q(v) ≥ 0`. This is BridgelandStability §3.1, finiteness.
  - The other inputs are Lemmas 9.5 and 9.6.
- **Lemma 21.21.** The Quot spaces of objects of phase at most `φ` are of finite type and universally
  closed.

*Needs:* §§3.1, 3.3, 6.2; BridgelandStability §§3.1–3.2.

### 6.4 The deformation theorem over a base

Prove Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, Theorem 22.2 (= Theorem 1.2), together with Li et al.,
Theorem 8.19 and Remark 8.20. `Stab_Λ(D(X)/S)` is a complex manifold, and the central charge map is a
local isomorphism into `Hom(Λ, ℂ)`. Locally it is a covering of the region of central charges with
`Q`-negative definite kernel. The route:

- apply BridgelandStability §5.1 on each fibre, with the uniform quadratic form;
- Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, Lemma 22.3: the deformed fibrewise conditions have locally
  constant central charges, and integrate over Dedekind schemes by Theorem 18.7;
- openness of geometric stability for the deformed family, from the universal closedness of
  `Quot^{≤φ}` (Lemma 21.21) for the original family;
- boundedness of the deformed family, from Lemma 21.20 applied to the original `σ`;
- conclude with Li et al., Lemmas 8.21 and 8.22.

*Needs:* §§5.3, 6.2, 6.3; BridgelandStability §§4.2, 5.1.

## Layer 7: the moduli theorem

### 7.1 The valuative criterion

Prove Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, Lemma 21.22: `M_σ(v, φ)` satisfies the strong existence
part of the valuative criterion over discrete valuation rings essentially of finite type over `S`. The
route uses §5.3, Corollary 20.10, Proposition 17.6 and Lemma 13.12.

*Needs:* §§5.3, 6.1, 6.2.

### 7.2 The theorem

Let `σ` be a stability condition over `S` with respect to `(Λ, v)`, let `v₀ ∈ Λ` be a class, and let
`φ` be a phase. Prove Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, Theorem 21.24 (1) and (2):

- `M^st_σ(v₀)` is an algebraic stack of finite type over `S` (Lemma 9.5).
- `M_σ(v₀, φ)` is an algebraic stack of finite type over `S` (Lemma 21.20, Proposition 20.8 and Lemma
  9.5), and it is universally closed over `S` (Lemmas 11.21 and 21.22, as in the proof there).
- If every `σ_s`-semistable object of class `v₀` and phase `φ` is geometrically stable, then
  `M_σ(v₀, φ)` is a `𝔾_m`-gerbe over its coarse moduli space, which is an algebraic space proper
  over `S`. The gerbe structure comes from Lemma 9.8. Separatedness comes from §1.2.

*Needs:* §§1.3, 3.1, 3.3, 6.3, 7.1; SchemeAndStackFoundations §1.20 (`QuasiCompactStack`,
`UniversallyClosedStack`, `IsProperStack.ofDVRLifting`).

## Layer 8: existence on smooth projective families

### 8.1 Products of projective lines and King stability

Over a field `K` of characteristic zero, prove:

- `{𝒪(I) = 𝒪(i₁) ⊠ ⋯ ⊠ 𝒪(iₙ) : I ∈ {0, 1}ⁿ}` is a full strong exceptional collection on `(ℙ¹)ⁿ`, by
  Beilinson's resolution of the diagonal on `ℙ¹` and the Künneth formula.
- **Bondal's theorem.** For a full strong exceptional collection with sum `T` and `A = End(T)`,
  `RHom(T, −)` is an equivalence `D((ℙ¹)ⁿ) ≃ D(mod-A)`; prove it also for the relative collection on
  `(ℙ¹_S)ⁿ` over any base.
- **King's theorem** (King, *Moduli of representations of finite dimensional algebras*), for stability
  functions on `mod-A` with real values: the semistable modules of each dimension vector form a
  bounded family, and semistability and stability are open in flat families of `A`-modules over any
  base.
- **Li et al., Theorem 5.4.** For `(n − 1)/n < b₀ < 1` and `0 < a < a(n, b₀)`, the stability
  condition `σ^{a,b₀}_{(ℙ¹)ⁿ}` of §4.3 is, after the action of `GL2PlusCover`, induced through Bondal's
  equivalence by a King stability function on `mod-A`. The constants do not depend on `K`
  (Remark 5.5).

*Needs:* §4.3; BridgelandStability §§2.3, 6.2.

### 8.2 Stability over `S` on `(ℙ¹_S)ⁿ`

Prove Li et al., Proposition 10.1. For every `S` as in Convention 1 and every
`(a, b) ∈ ℝ_{>0} × ℝ`, the fibrewise stability conditions `σ^{a,b}_{(ℙ¹_{κ(s)})ⁿ}` form a stability
condition over `S`. The route:

- **King region.** For `(a, b₀)` in the region of Theorem 5.4, openness and boundedness come from the
  relative King picture over `S`. Li et al. state that this is a consequence of the corresponding
  statements for finite-dimensional algebras (Remark 5.3). Here it is proved for the relative algebra
  `A_S` over `S` through the relative Bondal equivalence of §8.1.
- **Integrability over Dedekind schemes.** The relative exceptional collection gives a `C`-local
  heart with universal openness of flatness and condition (0). Then Theorem 18.7 applies (§5.3).
- **All parameters.** The set of `(a, b)` for which the conclusion holds is open, by the deformation
  theorem over a base (§6.4) with one quadratic form, and it is closed. So it is all of
  `ℝ_{>0} × ℝ`.

*Needs:* §§5.3, 6.4, 8.1.

### 8.3 Relative pullback and pushforward

Prove Li et al., Theorem 9.1. Let `X → S` and `Y → S` be as in Convention 1, and let `f : X → Y` be
finite over `S`.

- **(1) Pullback.** Let `f` be a closed embedding of finite Tor dimension, and `σ` a stability
  condition over `S` on `Y` with respect to `(Λ, v)` such that `f_{s*}𝒪_{X_s} ⊗ P_s(φ) ⊂ P_s(≥ φ)`
  for every `s` and `φ`. Then the fibrewise pullbacks `f_s^♯σ_s` form a stability condition over `S`
  on `X`, with respect to `(Λ, v ∘ f_*)`.
- **(2) Pushforward.** Let `f` be faithfully flat, with relative dualizing complex `ω•_f` in
  `D_perf(X)`, and `σ` a stability condition over `S` on `X` with respect to `(Λ, v)` such that
  `f_s^* f_{s*}(P_s(φ)) ⊂ P_s(≤ φ)` for every `s` and `φ`. Then the fibrewise pushforwards
  `f_{s♯}σ_s` form a stability condition over `S` on `Y`, with respect to `(Λ, v ∘ f^*)`.

The route:

- the fibrewise statements are §4.2 over each residue field;
- integrability transfers by the same constructions applied to `C`-local slicings (Li et al.,
  Appendix A: Theorem A.17, Corollary A.23 and Propositions A.24–A.25);
- for pullback, boundedness transfers by flattening (Li et al., Lemma 8.3, from generic flatness and
  flattening stratifications, SchemeAndStackFoundations §4.12) and Hom vanishing;
- for pushforward, boundedness transfers through a descent stack built from the Hom spaces of §1.2.
  Li et al. sketch this, and it is proved here;
- Lemma 8.22 then upgrades the conditions to Definition 8.17.

*Needs:* §§1.2, 4.2, 6.2, 6.3, 6.4; SchemeAndStackFoundations §§2.19, 4.12.

### 8.4 The existence theorem

Prove Li et al., Theorem 10.3, with Proposition 10.2. Let `π : X → S` be smooth and projective, with a
closed embedding `ι : X ↪ ℙⁿ_S` and `H = ι^*𝒪(1)`.

- **On `ℙⁿ_S` (Proposition 10.2).** The fibrewise `σ^{a,b}_{ℙⁿ_{κ(s)}}` of §4.3 form a stability
  condition over `S`, namely `(2ⁿ n!)⁻¹ ·` the relative pushforward (§8.3 (2)) of the stability
  condition over `S` of §8.2 along `(ℙ¹_S)ⁿ → ℙⁿ_S`.
- **On `X`.** There is `a₀ > 0` such that for every `(a, b)` with `a > a₀`, `ι^♯σ^{a,b}_{ℙⁿ_S}` is a
  stability condition over `S` (§8.3 (1)), with respect to the image lattice `Λ_H` of
  `K_num(X/S) → N(ℙⁿ_S/S)` (Li et al., (10.1)). `a₀` is uniform over `S` because the Hilbert
  polynomials of the fibres of `X → S` form a finite set (`familyHilbertPolynomials`) and the bound
  of §4.3 depends only on them.
- **The relative component.** Define `Stab†_H(D(X)/S)` as the connected component of
  `Stab_{Λ_H}(D(X)/S)` containing these stability conditions, and prove that it does not depend on
  the embedding, by §4.3 (Theorem 6.8) fibrewise and §6.4.
- **Geometricity.** Each `ι^♯σ^{a,b}_{ℙⁿ_S}` with `a > a₀` is geometric on every geometric fibre, with
  skyscraper sheaves of phase `1`.
- **Li et al., Corollary 10.5.** For a projective scheme `X` over a field `k` with ample class
  `H_X`, `Stab†_{H_X}(D(X)) = Stab†_{H_X}(D(X)/Spec k)`: every point of the absolute component is a
  stability condition over `k`.

**Corollary.** For every stability condition in `Stab†_H(D(X)/S)`, every class and every phase, the
moduli stack of semistable objects is of finite type and universally closed over `S`, by §7.2.

*Needs:* §§4.3, 6.4, 7.2, 8.2, 8.3; AlgebraicModuliForArithmeticGeometry §1.5.

## Layer 9: worked examples

### 9.1 A single variety

For `S = Spec K`, with `K` a field of characteristic zero, and `X` smooth projective over `K`, §8.4
gives stability conditions over `K` in `Stab†_H(D(X)/K)` (Li et al., Corollary 10.5). By §7.2, each of
them has moduli stacks of semistable objects of finite type and universally closed over `K`.

*Needs:* §§7.2, 8.4.

**Checks.**
- By Corollary 10.5 (§8.4), every point of the absolute component `Stab†_H(D(X))` is a stability
  condition over `Spec K`, so the moduli statement applies to all of `Stab†_H(D(X))`.
- Let `E` be an elliptic curve over an algebraically closed `K`, and `σ` a point of `Stab†_H(D(E)/K)`.
  Then `σ = g · σ_E` for some `g ∈ GL2PlusCover` (BridgelandStabilityPartII §5.2). Here `Λ_H` is
  identified with `ℤ²` by `(rank, degree)`, since the Hilbert polynomial of `ι_*F` determines the
  rank and degree of `F`. For the class `(1, d)` and the phase `φ` of a line bundle of degree `d`, the `σ`-semistable objects are exactly the
  line bundles of degree `d`. All of them are stable, and the coarse space of `M_σ((1, d), φ)` is
  `Pic^d(E) ≅ E`.

### 9.2 Constant families

Let `X₀` be smooth projective over a field `k` of characteristic zero, and `S` of finite type over `k`,
connected, with a `k`-point `s₀`. Prove that every stability condition over `S` on `X₀ × S` is the
product family of its fibre `σ_{s₀}` (Proposition 20.11), and that `σ_{s₀}` is a stability condition
over `k` on `X₀`: restriction along `Spec k → S` preserves the conditions of Definition 21.15. Prove also that the points of
`Stab†_H(D(X₀ × S)/S)` given by §8.4, for `H` pulled back from `X₀`, are the product families of the
points of `Stab†_H(D(X₀)/k)`.

*Needs:* §§6.1, 8.4.

## Downstream consumers

- The good moduli spaces of "Beyond this roadmap" complete Layer 7 to proper good moduli spaces in
  characteristic zero.

## Scope and ownership

This roadmap owns:

- **Layer 0.** Base change of `D(X)` along `T → S` in the forms stated, and the relative numerical
  lattices.
- **Layer 1.** Relatively perfect and universally gluable complexes, relative Hom spaces, and
  Lieblich's algebraic stack of complexes with its deformation theory and its simple locus.
- **Layer 2.** Local t-structures over a base, their base change, and flat, torsion and torsion-free
  objects.
- **Layer 3.** Moduli of objects as open substacks, boundedness, fibrewise t-structures, openness of
  flatness, Quot spaces and valuative criteria.
- **Layer 4.** Base change of stability conditions along field extensions, geometric stability,
  induced stability conditions along finite morphisms over any field, and the stability conditions
  of Li et al. over any field of characteristic zero, independent of the elliptic curve.
- **Layer 5.** HN structures over Dedekind schemes, weak HN structures, `C`-torsion theories,
  Langton–Maruyama reduction and Theorem 18.7.
- **Layer 6.** Flat families of fibrewise stability conditions, stability conditions over a base,
  finiteness, and the deformation theorem over a base.
- **Layer 7.** The moduli theorem: Theorem 21.24 (1)–(2).
- **Layer 8.** Exceptional collections on `(ℙ¹)ⁿ`, Bondal's theorem, King stability, relative
  pullback and pushforward, the relative component and the existence theorem for smooth projective
  families.
- **Layer 9.** The worked examples.

Not owned here:

- everything in BridgelandStability and BridgelandStabilityPartII;
- from SchemeAndStackFoundations: algebraic stacks and their properties, derived categories of schemes
  and their base change, deformation functors, Grothendieck existence, and Noetherian approximation;
- from AlgebraicModuliForArithmeticGeometry: Artin's criterion, semicontinuity for perfect complexes,
  and uniform regularity;
- from the Tau Ceti library: stacks in groupoids, the stack valuative criterion, `DQCoh`, and discrete
  valuation rings.

**Already in the library.** The pinned Tau Ceti implements none of the targets above. It implements the
Tau Ceti suppliers listed under "Exact supplier contracts". The suppliers from other roadmaps are
targets of those roadmaps.

## Exact supplier contracts

### From BridgelandStability

- `Slicing`, `PreStabilityCondition`, `StabilityCondition` and the support property.
- Bounded t-structures and hearts (§1.1).
- Stability functions and Proposition 5.3 (§§2.1, 2.3).
- Finiteness under the support property, and local finiteness (§§3.1–3.2).
- The topology (§4.2) and the deformation theorem (§5.1).
- `GL2PlusCover` (§6) and HRS tilting (§7.1).

### From BridgelandStabilityPartII

- Conventions 2, 8 and 9: `D(X)`, `f_♯` and `f^♯`, and the maps `ε`, `h` and `s`.
- Polishchuk's extension and transfer of t-structures, and constant families (§§2.1–2.2).
- Induced stability conditions along finite morphisms (§§4.1–4.3).
- Macrì's classification on curves (§5.2), weak stability conditions (§6.2), and the family
  `σ^{B,ω}` on `Eⁿ` (§6.5).
- The filtration on `(ℙ¹)ⁿ` and the stability conditions on `ℙⁿ` (§§7.2–7.3).
- Restriction to subvarieties (§8.1).

### From SchemeAndStackFoundations

- §0.9: `noetherian_approximation` and `finite_presentation_limits`.
- §§1.18–1.20: stacks in groupoids, `IsAlgebraicStack`, `QuasiCompactStack`, `IsSeparatedStack`,
  `UniversallyClosedStack` and `IsProperStack.ofDVRLifting`.
- §2.18: `DQCoh`, `DCoh`, `derivedPullback`, `projectionFormula` and `torIndependent_baseChange`.
- §2.19: the right adjoint `f^!` and the relative dualizing complex `ω•_f`.
- §4.12: `generic_flatness` and flattening stratifications.
- §§4.3–4.5: deformation functors, Schlessinger's theorem and obstruction theories.
- §4.10: Grothendieck existence.

### From AlgebraicModuliForArithmeticGeometry

- §1.5: `familyHilbertPolynomials`, `familyRegularity`.
- §7.1: `artin_stack_criterion` and `openness_of_versality`.
- §7.2: `fibre_betti_semicontinuity`.

### From EnhancedDerivedSheaves

- E1.8: `cohomologyBaseChange` for complexes over rings, used through affine covers.

### From Mathlib

- `DiscreteValuationRing`, `ValuationRing`.
- `AlgebraicGeometry.Scheme`, with flat, projective and finite morphisms.
- `QuadraticForm`, `TensorProduct`.

### From Tau Ceti

Paths are under `TauCeti/` on `main`.

- **Stacks** (`AlgebraicGeometry/Stack/`): `StackInGroupoids`, `twoFiberProduct`, `inertia`,
  `IsRepresentableBySpace`, and `StackInGroupoids.Hom.DVRLiftingAfterExtension` in
  `Stack/ValuativeCriterion.lean`.
- **Derived categories of schemes** (`AlgebraicGeometry/Modules/Derived/`): `DQCoh` and
  `Scheme.Hom.totalDirectImage`.
- **Cohomology in families** (`AlgebraicGeometry/Cohomology/`): `FlatBaseChange.lean`,
  `CohomologyAndBaseChange.lean`, `Semicontinuity.lean` and `Grauert.lean`.
- **Deformation functors** (`RingTheory/Deformation/`): `IsPredeformationFunctor` and
  `IsDeformationFunctor`.
- **Noetherian approximation** (`AlgebraicGeometry/Limits/Noetherian/`).
- **Discrete valuation rings** (`RingTheory/DiscreteValuationRing/`).

## Beyond this roadmap

*This section is a roadmap for future roadmaps. Contributors must not implement anything in it
under this roadmap.*

- **Good moduli spaces.**
  - The ingredients: Alper's good moduli spaces; Θ-reductivity and S-completeness; the
    Alper–Halpern-Leistner–Heinloth existence theorem (Theorem A); and Halpern-Leistner's
    Θ-stratification by Harder–Narasimhan filtrations (*On the structure of instability in moduli
    theory*, Proposition 6.2.7 and Theorem 6.5.3).
  - The payoff is Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, Theorem 21.24 (3): in characteristic zero,
    `M_σ(v, φ)` has a good moduli space that is an algebraic space proper over `S`.
  - This needs the local structure theory of algebraic stacks, which no Tau Ceti roadmap owns.
- **Singular fibres and positive characteristic.** Li et al. construct stability conditions over `S`
  for every flat projective family and every base field. This roadmap treats smooth families in
  characteristic zero.
- **Moduli of sheaves.**
  - Openness of slope and Gieseker semistability in families of sheaves, and boundedness of semistable
    sheaves (Simpson, Langer).
  - Relative slope stability on families of curves and surfaces (Bayer–Lahoz–Macrì–Nuer–Perry–Stellari,
    Theorem 24.1).
- **Positivity and projectivity.**
  - The relatively nef class of Theorem 21.25 and of Li et al., Remark 10.4.
  - Projectivity of the moduli spaces.
- **Semiorthogonal components.**
  - Kuznetsov's base change of semiorthogonal decompositions.
  - Stability conditions on Kuznetsov components in families.
  - The applications to cubic fourfolds (Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, Parts I and VI).
- **Mass–Hom bounds and reconstruction.**
  - Mass–Hom bounds (Halpern-Leistner–Robotis; Li et al., Theorem 7.5).
  - Bondal–Orlov reconstruction via moduli of skyscraper sheaves (Li et al., Theorem 11.7).
- **Tilt stability and threefolds** (Bayer–Lahoz–Macrì–Nuer–Perry–Stellari, §§25–28; Li et al.,
  Propositions 7.6–7.7).

## Provenance

The roadmap author's repository
[derived-alg-geo-lean](https://github.com/chris-dare-dev/derived-alg-geo-lean) (MIT/Apache-2.0)
contains partial formalizations of families of stability conditions
(`DerivedAlgGeo/Development/StabilityCondition/Families/` and
`DerivedAlgGeo/CategoryTheory/Triangulated/StabilityCondition/Families/`) and of moduli
(`DerivedAlgGeo/AlgebraicGeometry/Moduli/`). It is cited as a source only.

## References

- Arend Bayer, Martí Lahoz, Emanuele Macrì, Howard Nuer, Alexander Perry and Paolo Stellari,
  [*Stability conditions in families*](https://arxiv.org/abs/1902.08184), Publications
  mathématiques de l'IHÉS 133 (2021), 157–325.
  - Main Setup (§2), §§6, 14 and 19.
  - Definitions 4.10, 4.14, 5.4, 6.1, 6.3, 6.5, 6.15, 9.4, 10.1, 10.2, 10.4, 10.10, 12.18, 13.1,
    13.3, 13.5, 13.10, 14.12, 15.1, 16.3, 18.1, 18.5, 20.1, 20.5, 21.1, 21.3, 21.11, 21.13 and 21.15.
  - Proposition/Definitions 12.15 and 21.5.
  - Theorems 4.13, 5.3, 5.6, 5.7, 12.17, 16.1, 17.1, 18.7, 21.24 and 22.2.
  - Corollaries 5.8, 16.5 and 20.10.
  - Propositions 5.9, 9.2, 11.6, 11.11, 13.14, 17.6, 20.8 and 20.11.
  - Lemmas 8.9, 9.5, 9.6, 9.8, 11.2, 11.12, 11.21, 12.7, 13.11, 13.12, 20.3, 20.4, 20.9, 21.12,
    21.20, 21.21, 21.22 and 22.3.
  - Remarks 12.3, 20.6 and 21.2.
- Chunyi Li, Zhiyu Liu, Ziqi Liu, Emanuele Macrì, Alexander Perry, Paolo Stellari and Xiaolei Zhao,
  [*Stability conditions and moduli spaces on projective families*](https://arxiv.org/abs/2607.28411)
  (2026).
  - Setup 8.1 and Definition 8.17.
  - (5.2), (5.4) and (10.1).
  - Lemmas 3.10, 4.8, 5.8, 8.3, 8.21 and 8.22.
  - Remarks 5.3, 5.5 and 8.20.
  - Propositions 3.3, 3.8, 4.5, 4.10, 5.1, 5.2, 10.1, 10.2, B.6 and A.24–A.25.
  - Theorems 4.2, 5.4, 5.6, 6.2, 6.8, 8.19, 9.1, 10.3 and A.17.
  - Corollaries 10.5 and A.23.
- Max Lieblich, [*Moduli of complexes on a proper morphism*](https://arxiv.org/abs/math/0502198),
  Journal of Algebraic Geometry 15 (2006), 175–206.
  - Definitions 2.1.1 and 2.1.8.
  - Propositions 2.1.9, 2.1.10, 2.2.1, 3.5.1 and 3.6.1.
  - Corollaries 2.2.6, 3.6.5 and 4.3.3.
  - Lemmas 4.1.1 and 4.3.2.
  - Theorems 3.1.1 and 4.2.1.
- Dan Abramovich and Alexander Polishchuk, [*Sheaves of t-structures and valuative criteria for stable
  complexes*](https://arxiv.org/abs/math/0309435), Journal für die reine und angewandte Mathematik
  590 (2006), 89–130: Definition 4.2.1, Lemmas 4.2.2–4.2.4.
- Dulip Piyaratne and Yukinobu Toda, [*Moduli of Bridgeland semistable objects on 3-folds and
  Donaldson–Thomas invariants*](https://arxiv.org/abs/1504.01177), Journal für die reine und
  angewandte Mathematik 747 (2019): weak stability conditions (§2).
- Alastair King, *Moduli of representations of finite dimensional algebras*, Quarterly Journal of
  Mathematics 45 (1994), 515–530.
- Alexei Bondal, *Representations of associative algebras and coherent sheaves*, Mathematics of the
  USSR-Izvestiya 34 (1990), 23–42.
- Jarod Alper, Daniel Halpern-Leistner and Jochen Heinloth, [*Existence of moduli spaces for algebraic
  stacks*](https://arxiv.org/abs/1812.01128), Inventiones Mathematicae 234 (2023): Theorem A, for
  "Beyond this roadmap".
- Daniel Halpern-Leistner, [*On the structure of instability in moduli
  theory*](https://arxiv.org/abs/1411.0627): Proposition 6.2.7 and Theorem 6.5.3, for "Beyond this
  roadmap".
