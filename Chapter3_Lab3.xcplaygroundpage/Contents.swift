import Foundation

// =======================================================
// MARK: - Step 1: Define Core Protocols
// =======================================================

protocol EnergyConsumable {
    var energyLevel: Int { get set }
    mutating func consumeEnergy(amount: Int)
}

protocol Rechargeable: EnergyConsumable {
    mutating func recharge(amount: Int)
}

protocol EcoFriendly {
    var emissionLevel: Double { get }
    func ecoScore() -> String
}

// =======================================================
// MARK: - Step 2: Default Implementations (Protocol Extension)
// =======================================================

extension EnergyConsumable {
    mutating func consumeEnergy(amount: Int) {
        energyLevel = max(0, energyLevel - amount)
        print("Energy consumed: \(amount)%")
    }
}

extension Rechargeable {
    mutating func recharge(amount: Int) {
        energyLevel = min(100, energyLevel + amount)
        print("Energy recharged: \(amount)%")
    }
}

extension EcoFriendly {
    func ecoScore() -> String {
        switch emissionLevel {
        case 0:
            return "Excellent (Zero Emission)"
        case 0..<50:
            return "Good"
        default:
            return "High Emission"
        }
    }
}

// =======================================================
// MARK: - Step 3: Create ElectricScooter
// =======================================================

struct ElectricScooter: EnergyConsumable, Rechargeable, EcoFriendly {
    
    var energyLevel: Int = 100
    let emissionLevel: Double = 0.0
    
}

// =======================================================
// MARK: - Step 4: Create ElectricCar
// =======================================================

struct ElectricCar: EnergyConsumable, Rechargeable, EcoFriendly {
    
    var energyLevel: Int = 80
    let emissionLevel: Double = 0.0
    
}

// =======================================================
// MARK: - Step 5: Generic Charging Manager
// =======================================================

func manageCharging<T: EnergyConsumable & Rechargeable>(vehicle: inout T) {
    print("Charging vehicle...")
    vehicle.recharge(amount: 20)
}

// =======================================================
// MARK: - Step 6: Protocol Composition Type Alias
// =======================================================

typealias GreenVehicle = EnergyConsumable & Rechargeable & EcoFriendly

func evaluateVehicle<T: GreenVehicle>(_ vehicle: T) {
    print("Energy Level: \(vehicle.energyLevel)%")
    print("Eco Score: \(vehicle.ecoScore())")
}

// =======================================================
// MARK: - Step 7: Polymorphism with Existential Type
// =======================================================

var fleet: [any GreenVehicle] = [
    ElectricScooter(),
    ElectricCar()
]

// =======================================================
// MARK: - Testing the System
// =======================================================

print("========== Individual Testing ==========")

var scooter = ElectricScooter()
var car = ElectricCar()

print("\n--- Scooter ---")
print("Initial Energy: \(scooter.energyLevel)%")
scooter.consumeEnergy(amount: 30)
manageCharging(vehicle: &scooter)
evaluateVehicle(scooter)

print("\n--- Car ---")
print("Initial Energy: \(car.energyLevel)%")
car.consumeEnergy(amount: 40)
manageCharging(vehicle: &car)
evaluateVehicle(car)

print("\n========== Fleet Evaluation ==========")

for vehicle in fleet {
    print("\nVehicle in fleet:")
    print("Energy: \(vehicle.energyLevel)%")
    print("Eco Score: \(vehicle.ecoScore())")
}
