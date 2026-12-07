import LeanVerify.Correctness
namespace LeanVerify
def torpedo_electric_sparkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (torpedo_electric_sparkMint torpedo_electric_sparkInit 2 (2 * torpedo_electric_sparkUnitCostWei)).isSome = true := by decide
example : torpedo_electric_sparkMint { torpedo_electric_sparkInit with locked := 2 } 1 torpedo_electric_sparkUnitCostWei = none := by decide
example : torpedo_electric_sparkAcceptOwner torpedo_electric_sparkInit 0 = none := by decide
end LeanVerify
