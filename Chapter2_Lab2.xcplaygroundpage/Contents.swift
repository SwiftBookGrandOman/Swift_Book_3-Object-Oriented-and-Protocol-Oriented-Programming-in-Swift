//: [Previous](@previous)

import Foundation

// MARK: - Base Class

class Sensor {
    let id: String
    var isActive: Bool
    
    init(id: String, isActive: Bool = false) {
        self.id = id
        self.isActive = isActive
    }
    
    func activate() {
        isActive = true
        print("Sensor \(id) activated.")
    }
    
    func deactivate() {
        isActive = false
        print("Sensor \(id) deactivated.")
    }
    
    func description() -> String {
        return "Sensor ID: \(id), Active: \(isActive)"
    }
}


// MARK: - Subclass: EnergySensor

class EnergySensor: Sensor {
    var energyConsumption: Double
    
    init(id: String, energyConsumption: Double) {
        self.energyConsumption = energyConsumption
        super.init(id: id)
    }
    
    func measureEnergy() -> Double {
        return energyConsumption
    }
    
    override func description() -> String {
        return super.description() +
               ", Energy Consumption: \(energyConsumption) kWh"
    }
}


// MARK: - Subclass: SmartMeter

class SmartMeter: EnergySensor {
    var firmwareVersion: String
    var calibrationFactor: Double
    
    init(id: String,
         energyConsumption: Double,
         firmwareVersion: String,
         calibrationFactor: Double) {
        
        self.firmwareVersion = firmwareVersion
        self.calibrationFactor = calibrationFactor
        
        super.init(id: id, energyConsumption: energyConsumption)
    }
    
    override func measureEnergy() -> Double {
        let calibratedValue = energyConsumption * calibrationFactor
        print("Calibrated measurement applied.")
        return calibratedValue
    }
    
    func advancedReport() {
        print("SmartMeter Report:")
        print("Firmware: \(firmwareVersion)")
        print("Energy: \(measureEnergy()) kWh")
    }
    
    override func description() -> String {
        return super.description() +
               ", Firmware: \(firmwareVersion)"
    }
}


// MARK: - Testing the Hierarchy

let basicSensor = Sensor(id: "S-001")
let energySensor = EnergySensor(id: "E-001", energyConsumption: 120.5)
let smartMeter = SmartMeter(id: "SM-001",
                             energyConsumption: 200.0,
                             firmwareVersion: "v2.1",
                             calibrationFactor: 1.05)

// Activate devices
basicSensor.activate()
energySensor.activate()
smartMeter.activate()

print("------ Polymorphic Collection ------")

let devices: [Sensor] = [basicSensor, energySensor, smartMeter]

for device in devices {
    print(device.description())
}

print("------ Type Casting Example ------")

for device in devices {
    if let energyDevice = device as? EnergySensor {
        print("Measured Energy: \(energyDevice.measureEnergy()) kWh")
    }
}

print("------ SmartMeter Specific Behavior ------")

for device in devices {
    if let smart = device as? SmartMeter {
        smart.advancedReport()
    }
}

