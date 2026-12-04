import LeanVerify.Invariants
namespace LeanVerify
theorem netx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : netxMint st amt val = none := by
  simp [netxMint, hLock]

theorem netx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * netxUnitCostWei) : netxMint st amt val = none := by
  unfold netxMint
  simp [Nat.not_le_of_lt hUnder]

theorem netx_zero_owner_rejected (st : ContractState) :
    netxAcceptOwner st 0 = none := by
  simp [netxAcceptOwner]
end LeanVerify
