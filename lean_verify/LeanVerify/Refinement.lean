import LeanVerify.Correctness
namespace LeanVerify
def zkhom_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkhom_gateMint zkhom_gateInit 2 (2 * zkhom_gateUnitCostWei)).isSome = true := by decide
example : zkhom_gateMint { zkhom_gateInit with locked := 2 } 1 zkhom_gateUnitCostWei = none := by decide
example : zkhom_gateAcceptOwner zkhom_gateInit 0 = none := by decide
end LeanVerify
