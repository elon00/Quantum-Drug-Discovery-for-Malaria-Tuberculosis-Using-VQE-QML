import LeanVerify.Invariants
namespace LeanVerify
theorem quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qml_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMint st amt val = none := by
  simp [quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMint, hLock]

theorem quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qml_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlUnitCostWei) : quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMint st amt val = none := by
  unfold quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMint
  simp [Nat.not_le_of_lt hUnder]

theorem quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qml_zero_owner_rejected (st : ContractState) :
    quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlAcceptOwner st 0 = none := by
  simp [quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlAcceptOwner]
end LeanVerify
