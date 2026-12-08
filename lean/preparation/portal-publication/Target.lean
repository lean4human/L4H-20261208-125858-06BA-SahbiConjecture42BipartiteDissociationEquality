import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Powerset

/-- Each vertex of the subgraph induced by I has degree strictly less than k. -/
def sahbiKIndependent {V : Type*} [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (k : ℕ) (I : Finset V) : Prop :=
  ∀ v ∈ I, (I.filter (G.Adj v)).card < k

instance {V : Type*} [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (k : ℕ) (I : Finset V) : Decidable (sahbiKIndependent G k I) :=
  inferInstanceAs (Decidable (∀ v ∈ I, (I.filter (G.Adj v)).card < k))

/-- The largest cardinality of a k-independent set. -/
def sahbiBeta {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V)
    [DecidableRel G.Adj] (k : ℕ) : ℕ :=
  (Finset.univ.powerset.filter (sahbiKIndependent G k)).sup Finset.card

/-- Each outside vertex v belongs to a copy of the k-leaf star in G on S ∪ {v}.
Edges from the centre to the leaves suffice, so extra edges among the leaves are allowed. -/
def sahbiStarForming {V : Type*} [DecidableEq V] (G : SimpleGraph V)
    (k : ℕ) (S : Finset V) : Prop :=
  ∀ v, v ∉ S → ∃ (c : V) (L : Finset V), L.card = k ∧ c ∉ L ∧
    insert c L ⊆ insert v S ∧ (∀ ℓ ∈ L, G.Adj c ℓ) ∧ v ∈ insert c L

/-- A k-star-forming set with no k-star-forming proper subset. -/
def sahbiMinimalStarForming {V : Type*} [DecidableEq V] (G : SimpleGraph V)
    (k : ℕ) (S : Finset V) : Prop :=
  sahbiStarForming G k S ∧ ∀ T : Finset V, T ⊂ S → ¬ sahbiStarForming G k T

/-- The largest cardinality of an inclusion-minimal k-star-forming set. -/
noncomputable def sahbiSF {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) (k : ℕ) : ℕ := by
  classical
  exact (Finset.univ.powerset.filter (sahbiMinimalStarForming G k)).sup Finset.card

/-- Rafik Sahbi, arXiv:2610.03785v2, Conjecture 4.2, p. 4. Fin n represents
every finite vertex set up to relabelling, and a proper two-colouring expresses bipartiteness. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
    G.Colorable 2 → sahbiBeta G 2 = sahbiSF G 2
