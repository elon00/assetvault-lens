import LeanVerify.Correctness
namespace LeanVerify
def assetvault_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assetvault_lensMint assetvault_lensInit 2 (2 * assetvault_lensUnitCostWei)).isSome = true := by decide
example : assetvault_lensMint { assetvault_lensInit with locked := 2 } 1 assetvault_lensUnitCostWei = none := by decide
example : assetvault_lensAcceptOwner assetvault_lensInit 0 = none := by decide
end LeanVerify
