import Mathlib

def wishpool_target_prop : Prop :=
  ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
    let iss := fun (S : Set (Fin n)) =>
      ∃ p : Equiv.Perm (Fin n), ∀ i j : Fin n,
        G.Adj (p i) (p j) ↔
          (((i ∈ S ↔ j ∈ S) ∧ G.Adj i j) ∨
           (¬ (i ∈ S ↔ j ∈ S) ∧ ¬ G.Adj i j))
    let paired := fun x => ∃ y, G.Adj x y ∧ iss {x, y}
    (∀ x, iss {x} ∨ paired x) ∧
    ∃ u v, u ≠ v ∧ ¬ paired u ∧ ¬ paired v
