//: [Previous](@previous)

import Foundation

struct Product {
    let name: String
    let powerRating: Double  // in Watts
}
class EnergyMeter {
    let meterID: String
    private var connectedProducts: [Product] = []
    var costPerKWh: Double
    
    init(meterID: String, costPerKWh: Double) {
        self.meterID = meterID
        self.costPerKWh = costPerKWh
    }
    func connect(product: Product) {
        connectedProducts.append(product)
    }
    func totalPower() -> Double {
        connectedProducts.reduce(0) { $0 + $1.powerRating }
    }
    func estimatedMonthlyCost(hoursPerDay: Double) -> Double {
        let totalWatts = totalPower()
        let kWh = (totalWatts * hoursPerDay * 30) / 1000
        return kWh * costPerKWh
    }
}

class User {
    let name: String
    let email: String
    private var meters: [EnergyMeter] = []
    
    init(name: String, email: String) {
        self.name = name
        self.email = email
    }
    func addMeter(_ meter: EnergyMeter) {
        meters.append(meter)
    }
    func totalConsumption(hoursPerDay: Double) -> Double {
        meters.reduce(0) {
            $0 + $1.estimatedMonthlyCost(hoursPerDay: hoursPerDay)
        }
    }
}


let airConditioner = Product(name: "Air Conditioner", powerRating: 1500)
let heater = Product(name: "Heater", powerRating: 2000)

let meter = EnergyMeter(meterID: "MTR-001", costPerKWh: 0.20)
meter.connect(product: airConditioner)
meter.connect(product: heater)

let user = User(name: "Imen", email: "imen@example.com")
user.addMeter(meter)

let monthlyCost = user.totalConsumption(hoursPerDay: 5)
print("Estimated monthly cost: \(monthlyCost)")

