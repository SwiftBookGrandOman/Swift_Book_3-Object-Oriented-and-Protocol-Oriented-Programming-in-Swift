//: [Previous](@previous)

import Foundation

struct EnergyDevice {
    let id: UUID
    let name: String
    var consumption: Double
}
protocol EnergyDeviceRepository {
    func add(_ device: EnergyDevice)
    func getAll() -> [EnergyDevice]
}
// Bad Design
/*
 class EnergyManager {
    let repository = ConcreteDeviceRepository()
}
 */
// Good design with Protocol Injection
class EnergyManager {
    
    private let repository: EnergyDeviceRepository
    
    init(repository: EnergyDeviceRepository) {
        self.repository = repository
    }
}
