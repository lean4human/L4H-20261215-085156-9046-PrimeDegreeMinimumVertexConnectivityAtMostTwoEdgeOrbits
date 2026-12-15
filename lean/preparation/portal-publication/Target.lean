import Mathlib

open SimpleGraph

/-- The minimum size of a vertex deletion leaving at most one vertex or a
non-preconnected induced graph. This gives connectivity `n - 1` for a complete graph. -/
noncomputable def primeDegreeVertexConnectivity {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : ℕ :=
  sInf {k : ℕ | ∃ C : Finset V, C.card = k ∧
    ((Finset.univ \ C).card ≤ 1 ∨ ¬ (G.induce {v | v ∉ C}).Preconnected)}

/-- A degree-`d` graph on `n` vertices with connectivity `k`. The two unordered edge
representatives may coincide, and the automorphisms act on the whole graph. -/
def primeDegreeRealizes (d k n : ℕ) : Prop :=
  ∃ (G : SimpleGraph (Fin n)) (hG : DecidableRel G.Adj),
    letI := hG
    G.Connected ∧ (∀ v, G.degree v = d) ∧
      (∃ r₁ r₂ : G.edgeSet, ∀ e : G.edgeSet,
        (∃ f : G ≃g G, f.mapEdgeSet r₁ = e) ∨
        (∃ f : G ≃g G, f.mapEdgeSet r₂ = e)) ∧
      primeDegreeVertexConnectivity G = k

/-- The finite test at `k < d`. The factorization bounds the order of `H`
by `(d - 1) / 2`. -/
def primeDegreeCriterion (d k : ℕ) : Prop :=
  k < d ∧ ∃ a m : ℕ, 2 ≤ a ∧ 2 ≤ m ∧ k = m * a ∧ 1 ≤ d - k ∧ d - k < a ∧
    ∃ (H : SimpleGraph (Fin a)) (hH : DecidableRel H.Adj),
      letI := hH
      H.Connected ∧ (∀ v, H.degree v = d - k) ∧
        (∀ x y : Fin a, ∃ f : H ≃g H, f x = y) ∧
        (∀ e e' : H.edgeSet, ∃ f : H ≃g H, f.mapEdgeSet e = e')

/-- Bašić and Potočnik, arXiv:2612.18646v1, §6, p. 15, paragraph 1.
The least candidate is the minimum over all finite orders and is realized on
`2 * k` vertices by the first conjunct. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, Nat.Prime d → 13 ≤ d → d % 6 = 1 →
    (∀ k : ℕ, k < d →
      ((∃ n : ℕ, primeDegreeRealizes d k n) ↔ primeDegreeCriterion d k) ∧
      (primeDegreeCriterion d k → primeDegreeRealizes d k (2 * k))) ∧
    ∃ k : ℕ, IsLeast {j : ℕ | primeDegreeCriterion d j} k ∧
      IsLeast {j : ℕ | ∃ n : ℕ, primeDegreeRealizes d j n} k
