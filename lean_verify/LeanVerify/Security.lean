import LeanVerify.Invariants
namespace LeanVerify
theorem mirage_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : mirageMint st amt val = none := by
  simp [mirageMint, hLock]

theorem mirage_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * mirageUnitCostWei) : mirageMint st amt val = none := by
  unfold mirageMint
  simp [Nat.not_le_of_lt hUnder]

theorem mirage_zero_owner_rejected (st : ContractState) :
    mirageAcceptOwner st 0 = none := by
  simp [mirageAcceptOwner]
end LeanVerify
