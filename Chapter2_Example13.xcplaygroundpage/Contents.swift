//: [Previous](@previous)

import Foundation

if sensor is SmartMeter {
    print("This is a SmartMeter")
}
if let smart = sensor as? SmartMeter {
    print("SmartMeter detected")
}
let smart = sensor as! SmartMeter
