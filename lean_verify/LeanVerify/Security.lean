import LeanVerify.Invariants
namespace LeanVerify
theorem agora_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : agora_lensMint st amt val = none := by
  simp [agora_lensMint, hLock]

theorem agora_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * agora_lensUnitCostWei) : agora_lensMint st amt val = none := by
  unfold agora_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem agora_lens_zero_owner_rejected (st : ContractState) :
    agora_lensAcceptOwner st 0 = none := by
  simp [agora_lensAcceptOwner]
end LeanVerify
