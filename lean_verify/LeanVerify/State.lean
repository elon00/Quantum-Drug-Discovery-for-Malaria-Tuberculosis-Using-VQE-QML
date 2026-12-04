import LeanVerify.Types
namespace LeanVerify
structure ContractState where
  owner : Nat
  pendingOwner : Nat
  locked : Nat
  totalSupply : Nat
  senderBalance : Nat
  deriving Repr, DecidableEq
end LeanVerify
