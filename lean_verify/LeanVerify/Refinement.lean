import LeanVerify.Correctness
namespace LeanVerify
def fertilizertrack_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (fertilizertrack_aiExecute fertilizertrack_aiInitNode 101 5 true).isSome = true := by decide
example : fertilizertrack_aiExecute fertilizertrack_aiInitNode 101 5 false = none := by decide
example : fertilizertrack_aiExecute { fertilizertrack_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
