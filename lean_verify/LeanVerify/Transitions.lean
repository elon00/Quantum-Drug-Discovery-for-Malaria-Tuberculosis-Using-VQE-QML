import LeanVerify.State
namespace LeanVerify
def quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlUnitCostWei then none
  else if st.totalSupply + amount > quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
