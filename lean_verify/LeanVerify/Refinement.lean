import LeanVerify.Correctness
namespace LeanVerify
def curatorx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (curatorx_gateMint curatorx_gateInit 2 (2 * curatorx_gateUnitCostWei)).isSome = true := by decide
example : curatorx_gateMint { curatorx_gateInit with locked := 2 } 1 curatorx_gateUnitCostWei = none := by decide
example : curatorx_gateAcceptOwner curatorx_gateInit 0 = none := by decide
end LeanVerify
