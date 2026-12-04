import LeanVerify.Correctness
namespace LeanVerify
def shillInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shillMint shillInit 2 (2 * shillUnitCostWei)).isSome = true := by decide
example : shillMint { shillInit with locked := 2 } 1 shillUnitCostWei = none := by decide
example : shillAcceptOwner shillInit 0 = none := by decide
end LeanVerify
