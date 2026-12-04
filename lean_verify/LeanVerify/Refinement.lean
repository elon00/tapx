import LeanVerify.Correctness
namespace LeanVerify
def tapxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tapxMint tapxInit 2 (2 * tapxUnitCostWei)).isSome = true := by decide
example : tapxMint { tapxInit with locked := 2 } 1 tapxUnitCostWei = none := by decide
example : tapxAcceptOwner tapxInit 0 = none := by decide
end LeanVerify
