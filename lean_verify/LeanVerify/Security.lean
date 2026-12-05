import LeanVerify.Invariants
namespace LeanVerify
theorem curatorx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : curatorx_gateMint st amt val = none := by
  simp [curatorx_gateMint, hLock]

theorem curatorx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * curatorx_gateUnitCostWei) : curatorx_gateMint st amt val = none := by
  unfold curatorx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem curatorx_gate_zero_owner_rejected (st : ContractState) :
    curatorx_gateAcceptOwner st 0 = none := by
  simp [curatorx_gateAcceptOwner]
end LeanVerify
