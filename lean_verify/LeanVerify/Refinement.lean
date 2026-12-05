import LeanVerify.Correctness
namespace LeanVerify
def albert_einstein_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (albert_einstein_aiMint albert_einstein_aiInit 2 (2 * albert_einstein_aiUnitCostWei)).isSome = true := by decide
example : albert_einstein_aiMint { albert_einstein_aiInit with locked := 2 } 1 albert_einstein_aiUnitCostWei = none := by decide
example : albert_einstein_aiAcceptOwner albert_einstein_aiInit 0 = none := by decide
end LeanVerify
