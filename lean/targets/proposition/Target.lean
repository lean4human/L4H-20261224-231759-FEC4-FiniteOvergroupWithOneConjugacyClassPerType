import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Algebra.Group.Equiv.Defs
import Mathlib.SetTheory.Cardinal.Finite

def oneSubgroupClass (A G : Type) [Group A] [Group G] : Prop :=
  ∃ H : Subgroup G, Nonempty (A ≃* H) ∧
    ∀ K : Subgroup G, Nonempty (A ≃* K) →
      ∃ g : G, ∀ x : G, x ∈ H ↔ g * x * g⁻¹ ∈ K

def wishpool_target_prop : Prop :=
  ∀ (A B : Type) [Group A] [Group B] [Finite A] [Finite B],
    ¬ Nonempty (A ≃* B) →
    ∃ (G : Type) (_ : Group G) (_ : Finite G),
      Nat.card A < Nat.card G ∧ Nat.card B < Nat.card G ∧
      oneSubgroupClass A G ∧ oneSubgroupClass B G
