//: [Previous](@previous)

import Foundation

class Sensor {
    var id: String
    var isActive: Bool
    
    init(id: String, isActive: Bool = true) {
        self.id = id
        self.isActive = isActive
    }
    
    func activate() {
        isActive = true
    }
    
    func deactivate() {
        isActive = false
    }
}
class EnergySensor: Sensor {
    var energyConsumption: Double
    
    init(id: String, energyConsumption: Double) {
        self.energyConsumption = energyConsumption
        super.init(id: id)
    }
    
    func measureEnergy() -> Double {
        return energyConsumption
    }
}
