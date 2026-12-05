import LeanVerify.Transitions
namespace LeanVerify
def howard_florey_aiCurvePrice (supply : Nat) : Nat :=
  howard_florey_aiInitialPrice + howard_florey_aiSlope * supply
end LeanVerify
