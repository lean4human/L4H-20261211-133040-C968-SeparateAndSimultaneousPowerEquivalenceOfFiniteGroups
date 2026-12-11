import Mathlib

def wishpool_target_prop : Prop :=
  ∃ (G H : Type) (groupG : Group G) (groupH : Group H),
    letI : Group G := groupG
    letI : Group H := groupH
    Finite G ∧ Finite H ∧
      (∀ t : ℤ, ∃ f : G ≃ H, ∀ g : G, f (g ^ t) = (f g) ^ t) ∧
      ¬ (∃ f : G ≃ H, ∀ (g : G) (t : ℤ), f (g ^ t) = (f g) ^ t)
