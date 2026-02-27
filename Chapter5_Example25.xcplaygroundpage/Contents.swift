//: [Previous](@previous)

import Foundation

protocol Vehicle {
    func drive()
}

struct Car: Vehicle {
    func drive() {
        print("Driving a car")
    }
}

struct Bike: Vehicle {
    func drive() {
        print("Riding a bike")
    }
}

enum VehicleFactory {
    
    static func create(type: String) -> Vehicle {
        switch type {
        case "car":
            return Car()
        case "bike":
            return Bike()
        default:
            fatalError("Unknown vehicle type")
        }
    }
}
