import LeanVerify.Invariants
namespace LeanVerify
theorem junta_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : juntaMint st amt val = none := by
  simp [juntaMint, hLock]

theorem junta_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * juntaUnitCostWei) : juntaMint st amt val = none := by
  unfold juntaMint
  simp [Nat.not_le_of_lt hUnder]

theorem junta_zero_owner_rejected (st : ContractState) :
    juntaAcceptOwner st 0 = none := by
  simp [juntaAcceptOwner]
end LeanVerify
