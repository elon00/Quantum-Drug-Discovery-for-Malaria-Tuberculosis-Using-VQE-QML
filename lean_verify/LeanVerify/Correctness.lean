import LeanVerify.Security
namespace LeanVerify
theorem quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qml_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMint st amt val = some st') :
    st'.totalSupply <= quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qml_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
