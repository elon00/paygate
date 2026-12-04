import LeanVerify.Invariants
namespace LeanVerify
theorem paygate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : paygateMint st amt val = none := by
  simp [paygateMint, hLock]

theorem paygate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * paygateUnitCostWei) : paygateMint st amt val = none := by
  unfold paygateMint
  simp [Nat.not_le_of_lt hUnder]

theorem paygate_zero_owner_rejected (st : ContractState) :
    paygateAcceptOwner st 0 = none := by
  simp [paygateAcceptOwner]
end LeanVerify
