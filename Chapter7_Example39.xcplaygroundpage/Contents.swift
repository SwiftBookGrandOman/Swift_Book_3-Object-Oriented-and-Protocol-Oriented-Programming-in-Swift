//: [Previous](@previous)

import Foundation
//Energy Device Model
struct EnergyDevice {
    let id: UUID
    let name: String
    var consumption: Double
}
//Task Model
struct EnergyTask {
    let id: UUID
    let description: String
    var isCompleted: Bool
}
//
protocol EnergyDeviceRepository {
    func add(_ device: EnergyDevice)
    func getAll() -> [EnergyDevice]
}
//
protocol EnergyTaskRepository {
    func add(_ task: EnergyTask)
    func getAll() -> [EnergyTask]
}
