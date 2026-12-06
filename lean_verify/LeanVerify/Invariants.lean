import LeanVerify.Transitions
namespace LeanVerify
def judea_pearl_aiCurvePrice (supply : Nat) : Nat :=
  judea_pearl_aiInitialPrice + judea_pearl_aiSlope * supply
end LeanVerify
