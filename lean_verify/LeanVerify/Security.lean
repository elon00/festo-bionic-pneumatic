import LeanVerify.Invariants
namespace LeanVerify
theorem festo_bionic_pneumatic_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : festo_bionic_pneumaticMint st amt val = none := by
  simp [festo_bionic_pneumaticMint, hLock]

theorem festo_bionic_pneumatic_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * festo_bionic_pneumaticUnitCostWei) : festo_bionic_pneumaticMint st amt val = none := by
  unfold festo_bionic_pneumaticMint
  simp [Nat.not_le_of_lt hUnder]

theorem festo_bionic_pneumatic_zero_owner_rejected (st : ContractState) :
    festo_bionic_pneumaticAcceptOwner st 0 = none := by
  simp [festo_bionic_pneumaticAcceptOwner]
end LeanVerify
