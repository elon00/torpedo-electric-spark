import LeanVerify.Security
namespace LeanVerify
theorem torpedo_electric_spark_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : torpedo_electric_sparkMint st amt val = some st') :
    st'.totalSupply <= torpedo_electric_sparkMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold torpedo_electric_sparkMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem torpedo_electric_spark_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : torpedo_electric_sparkMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold torpedo_electric_sparkMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
