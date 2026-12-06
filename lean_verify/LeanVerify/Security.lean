import LeanVerify.Invariants
namespace LeanVerify
theorem zkhom_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkhom_gateMint st amt val = none := by
  simp [zkhom_gateMint, hLock]

theorem zkhom_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkhom_gateUnitCostWei) : zkhom_gateMint st amt val = none := by
  unfold zkhom_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkhom_gate_zero_owner_rejected (st : ContractState) :
    zkhom_gateAcceptOwner st 0 = none := by
  simp [zkhom_gateAcceptOwner]
end LeanVerify
