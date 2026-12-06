import LeanVerify.Invariants
namespace LeanVerify
theorem torpedo_electric_spark_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : torpedo_electric_sparkMint st amt val = none := by
  simp [torpedo_electric_sparkMint, hLock]

theorem torpedo_electric_spark_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * torpedo_electric_sparkUnitCostWei) : torpedo_electric_sparkMint st amt val = none := by
  unfold torpedo_electric_sparkMint
  simp [Nat.not_le_of_lt hUnder]

theorem torpedo_electric_spark_zero_owner_rejected (st : ContractState) :
    torpedo_electric_sparkAcceptOwner st 0 = none := by
  simp [torpedo_electric_sparkAcceptOwner]
end LeanVerify
