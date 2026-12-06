import LeanVerify.Correctness
namespace LeanVerify
def festo_bionic_pneumaticInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (festo_bionic_pneumaticMint festo_bionic_pneumaticInit 2 (2 * festo_bionic_pneumaticUnitCostWei)).isSome = true := by decide
example : festo_bionic_pneumaticMint { festo_bionic_pneumaticInit with locked := 2 } 1 festo_bionic_pneumaticUnitCostWei = none := by decide
example : festo_bionic_pneumaticAcceptOwner festo_bionic_pneumaticInit 0 = none := by decide
end LeanVerify
