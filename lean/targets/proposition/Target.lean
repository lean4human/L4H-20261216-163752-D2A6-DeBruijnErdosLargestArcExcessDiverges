import Mathlib

/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/

-- Definitions adapted from the pinned Formal Conjectures file:
-- 9bc65daced6ad17f08f3fada894af359ce75c38b/FormalConjectures/ErdosProblems/1221.lean

/-- Represent the first n points by their fractional parts. -/
noncomputable def e1221Points (a : ℕ → ℝ) (n : ℕ) : Fin n → ℝ := fun j => Int.fract (a j)

/-- Order the first n representatives increasingly. -/
noncomputable def e1221SortedPoint (a : ℕ → ℝ) (n : ℕ) : Fin n → ℝ :=
  e1221Points a n ∘ Tuple.sort (e1221Points a n)

/-- Lift the cyclic order to the real line, adding one per full turn. -/
noncomputable def e1221Unrolled (a : ℕ → ℝ) (n j : ℕ) : ℝ :=
  if h : 0 < n then e1221SortedPoint a n ⟨j % n, Nat.mod_lt j h⟩ + ((j / n : ℕ) : ℝ) else 0

/-- The sum of r consecutive gaps from the given starting point. -/
noncomputable def e1221Span (a : ℕ → ℝ) (n r i : ℕ) : ℝ := e1221Unrolled a n (i + r) - e1221Unrolled a n i

/-- The maximum span among the n cyclic starting points. -/
noncomputable def e1221MaxSpan (a : ℕ → ℝ) (n r : ℕ) : ℝ := ⨆ i : Fin n, e1221Span a n r i

/-- The infimum of the upper limits over sequences of distinct circle points. -/
noncomputable def e1221BigLambda (r : ℕ) : ENNReal :=
  ⨅ (a : ℕ → ℝ) (_ : Function.Injective fun k ↦ Int.fract (a k)),
    Filter.limsup (fun n : ℕ => ENNReal.ofReal ((n : ℝ) * e1221MaxSpan a n r)) Filter.atTop

def wishpool_target_prop : Prop :=
  ∀ K : ℝ, ∃ R : ℕ, 0 < R ∧ ∀ r : ℕ, R ≤ r →
    ENNReal.ofReal ((r : ℝ) + K) < e1221BigLambda r
