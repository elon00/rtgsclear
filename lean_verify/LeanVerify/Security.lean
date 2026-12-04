import LeanVerify.Invariants
namespace LeanVerify
theorem rtgsclear_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rtgsclearMint st amt val = none := by
  simp [rtgsclearMint, hLock]

theorem rtgsclear_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rtgsclearUnitCostWei) : rtgsclearMint st amt val = none := by
  unfold rtgsclearMint
  simp [Nat.not_le_of_lt hUnder]

theorem rtgsclear_zero_owner_rejected (st : ContractState) :
    rtgsclearAcceptOwner st 0 = none := by
  simp [rtgsclearAcceptOwner]
end LeanVerify
