-- trureturing-ref: 6a8f937d37846efcc7c664305f7b5038f5239c57
import Target
import D5.S3.Combinatorics.Graph.StarFormingDissociationRefutation

open D5.S3.Combinatorics.Graph.StarFormingDissociationRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro conjecture
  apply result
  intro n G _ bipartite
  have sameFamily :
      Finset.univ.powerset.filter (IsKIndependent G 2) =
        Finset.univ.powerset.filter (sahbiKIndependent G 2) := by
    ext I
    simp only [Finset.mem_filter, IsKIndependent, sahbiKIndependent]
  have sameBeta : beta G 2 = sahbiBeta G 2 :=
    congrArg (fun sets => sets.sup Finset.card) sameFamily
  have sameSF : sahbiSF G 2 = SF G 2 := rfl
  exact sameBeta.trans ((conjecture n G bipartite).trans sameSF)
