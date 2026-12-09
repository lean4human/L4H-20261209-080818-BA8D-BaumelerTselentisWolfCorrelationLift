import Mathlib

/- Copyright 2026 The Omega Institute
   SPDX-License-Identifier: Apache-2.0
   Definitions adapted from TrureTuring commit 837f9c718ae0607cf45876459311ba4677717d22. -/

open Finset

/-- A publicly labelled ordered sender–receiver pair. -/
abbrev BaumelerCorrelationLift.Arc (n : ℕ) := {e : Fin n × Fin n // e.1 ≠ e.2}

open BaumelerCorrelationLift

/-- The probability of output zero for each input and arc. -/
abbrev BaumelerCorrelationLift.Behavior (n : ℕ) := Bool → Arc n → ℝ

def BaumelerCorrelationLift.ProbabilityBox {n : ℕ} (p : Behavior n) : Prop :=
  ∀ x e, p x e ∈ Set.Icc 0 1

/-- The definite-causal polytope of Definition 7, Eq. (37). -/
def BaumelerCorrelationLift.causal (n : ℕ) : Set (Behavior n) :=
  {p | ProbabilityBox p ∧
    ∃ (weight : Fin n → ℝ) (k : Arc n → ℝ) (l : Behavior n),
      (∀ r, 0 ≤ weight r) ∧ (∑ r, weight r) = 1 ∧
      (∀ e, k e ∈ Set.Icc 0 1) ∧ ProbabilityBox l ∧
      ∀ x e, p x e = weight e.val.2 * k e + (1 - weight e.val.2) * l x e}

/-- The weak source-digraph polytope of Definition 13, Eqs. (58)–(60). -/
def BaumelerCorrelationLift.kefalopodaPolytope (n : ℕ) : Set (Arc n → ℝ) :=
  {x | (∀ e, 0 ≤ x e) ∧ (3 ≤ n → ∀ e, x e ≤ 1) ∧
    ∀ (f : Fin n → Fin n) (hf : ∀ i, f i ≠ i), ∑ i, x ⟨(f i, i), hf i⟩ ≤ (n : ℝ) - 1}

/-- A supporting graph inequality with a nonempty tight face of codimension one. -/
def BaumelerCorrelationLift.IsGraphFacet {n : ℕ} (w : Arc n → ℝ) (c : ℝ) : Prop :=
  w ≠ 0 ∧
    (∀ y ∈ kefalopodaPolytope n, ∑ e, w e * y e ≤ c) ∧
    let tight := {y ∈ kefalopodaPolytope n | ∑ e, w e * y e = c}
    tight.Nonempty ∧ Module.finrank ℝ (affineSpan ℝ tight).direction + 1 = Fintype.card (Arc n)

/-- The lift in Definition 14, Eqs. (61)–(63), using every graph facet. -/
def BaumelerCorrelationLift.literallyWeak (n : ℕ) : Set (Behavior n) :=
  {p | ProbabilityBox p ∧
    ∀ (w : Arc n → ℝ) (c : ℝ), IsGraphFacet w c →
      ∀ (φ : Arc n → ℝ), (∀ e, φ e = -1 ∨ φ e = 1) →
        ∑ e, φ e * w e * (p false e - p true e) ≤ c}

/-- The equality asked in Section 6 of Graphical Tests of Causality. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → causal n = literallyWeak n
