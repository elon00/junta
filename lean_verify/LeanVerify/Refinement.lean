import LeanVerify.Correctness
namespace LeanVerify
def juntaInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (juntaMint juntaInit 2 (2 * juntaUnitCostWei)).isSome = true := by decide
example : juntaMint { juntaInit with locked := 2 } 1 juntaUnitCostWei = none := by decide
example : juntaAcceptOwner juntaInit 0 = none := by decide
end LeanVerify
