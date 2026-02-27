//: [Previous](@previous)

import Foundation

class SmartMeter: EnergySensor {
    
    override func measureEnergy() -> Double {
        print("Measuring energy with calibration...")
        return energyConsumption * 1.02
    }
}
override func activate() {
    super.activate()
    print("SmartMeter activated with diagnostics.")
}
final class SecureSensor: Sensor {
}
class Sensor {
    final func reset() {
        print("Resetting sensor...")
    }
}
