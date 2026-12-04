import LeanVerify.Correctness
namespace LeanVerify
def quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMint quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlInit 2 (2 * quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlUnitCostWei)).isSome = true := by decide
example : quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMint { quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlInit with locked := 2 } 1 quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlUnitCostWei = none := by decide
example : quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlAcceptOwner quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlInit 0 = none := by decide
end LeanVerify
