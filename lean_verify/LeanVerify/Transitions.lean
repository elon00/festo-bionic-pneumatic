import LeanVerify.State
namespace LeanVerify
def festo_bionic_pneumaticMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * festo_bionic_pneumaticUnitCostWei then none
  else if st.totalSupply + amount > festo_bionic_pneumaticMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def festo_bionic_pneumaticAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
