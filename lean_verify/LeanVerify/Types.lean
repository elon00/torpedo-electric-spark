-- Grounded in torpedo-electric-spark (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def torpedo_electric_sparkUnitCostWei : Nat := 100000
def torpedo_electric_sparkMaxCap : Nat := 10000
def torpedo_electric_sparkDecimals : Nat := 18
inductive TorpedoElectricSparkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
