//: [Previous](@previous)

import Foundation

let sensors: [Sensor] = [
    EnergySensor(id: "E1", energyConsumption: 50),
    SmartMeter(id: "S1", energyConsumption: 70)
]

for sensor in sensors {
    print(sensor)
}
for sensor in sensors {
    if let energySensor = sensor as? EnergySensor {
        print(energySensor.measureEnergy())
    }
}
