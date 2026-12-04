import LeanVerify.Invariants
namespace LeanVerify
theorem hushx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hushxMint st amt val = none := by
  simp [hushxMint, hLock]

theorem hushx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hushxUnitCostWei) : hushxMint st amt val = none := by
  unfold hushxMint
  simp [Nat.not_le_of_lt hUnder]

theorem hushx_zero_owner_rejected (st : ContractState) :
    hushxAcceptOwner st 0 = none := by
  simp [hushxAcceptOwner]
end LeanVerify
