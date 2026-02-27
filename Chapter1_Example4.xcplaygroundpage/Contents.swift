//: [Previous](@previous)

import Foundation
class SmartPlug {
    let id: String
    var isOn: Bool

    init(id: String, isOn: Bool) {
        self.id = id
        self.isOn = isOn
    }
}
class PowerUsage {
    var watts: Double
    var hours: Double

    var energyConsumed: Double {
        watts * hours
    }
}
