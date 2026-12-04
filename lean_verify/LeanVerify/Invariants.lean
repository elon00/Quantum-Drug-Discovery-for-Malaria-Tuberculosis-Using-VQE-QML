import LeanVerify.Transitions
namespace LeanVerify
def quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quantum_drug_discovery_for_malaria_tuberculosis_using_vqe_qmlMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
