import LeanVerify.Correctness
namespace LeanVerify
def paygateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (paygateMint paygateInit 2 (2 * paygateUnitCostWei)).isSome = true := by decide
example : paygateMint { paygateInit with locked := 2 } 1 paygateUnitCostWei = none := by decide
example : paygateAcceptOwner paygateInit 0 = none := by decide
end LeanVerify
