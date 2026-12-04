import LeanVerify.Correctness
namespace LeanVerify
def rtgsclearInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rtgsclearMint rtgsclearInit 2 (2 * rtgsclearUnitCostWei)).isSome = true := by decide
example : rtgsclearMint { rtgsclearInit with locked := 2 } 1 rtgsclearUnitCostWei = none := by decide
example : rtgsclearAcceptOwner rtgsclearInit 0 = none := by decide
end LeanVerify
