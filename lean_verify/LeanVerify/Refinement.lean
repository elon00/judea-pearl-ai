import LeanVerify.Correctness
namespace LeanVerify
def judea_pearl_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (judea_pearl_aiDisburse judea_pearl_aiInitReserve 7 200).isSome = true := by decide
example : judea_pearl_aiDisburse judea_pearl_aiInitReserve 9 200 = none := by decide
example : judea_pearl_aiDisburse judea_pearl_aiInitReserve 7 600 = none := by decide
end LeanVerify
