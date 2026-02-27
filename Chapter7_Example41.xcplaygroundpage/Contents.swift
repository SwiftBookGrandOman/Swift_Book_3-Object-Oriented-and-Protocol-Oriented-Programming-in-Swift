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
class EnergyManager {
    
    private let repository: EnergyDeviceRepository
    
    init(repository: EnergyDeviceRepository) {
        self.repository = repository
    }
}
//Mock Repository
class MockDeviceRepository: EnergyDeviceRepository {
    private var devices: [EnergyDevice] = []
    func add(_ device: EnergyDevice) {
        devices.append(device)
    }
    func getAll() -> [EnergyDevice] {
        return devices
    }
}
//TEST
let mockRepo = MockDeviceRepository()
let manager = EnergyManager(repository: mockRepo)
