//: [Previous](@previous)

import Foundation

class Thermostat {
    private var temperature: Double

    init(temperature: Double) {
        self.temperature = temperature
    }

    func increase(by amount: Double) {
        temperature += amount
    }

    func readTemperature() -> Double {
        temperature
    }
}
