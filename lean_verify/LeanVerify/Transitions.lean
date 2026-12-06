import LeanVerify.State
namespace LeanVerify
def torpedo_electric_sparkMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * torpedo_electric_sparkUnitCostWei then none
  else if st.totalSupply + amount > torpedo_electric_sparkMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def torpedo_electric_sparkAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
