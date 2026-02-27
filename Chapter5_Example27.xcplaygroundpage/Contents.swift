//: [Previous](@previous)

import Foundation

protocol Coffee {
    func cost() -> Double
}

struct BasicCoffee: Coffee {
    func cost() -> Double { 2.0 }
}
// Decorator
struct MilkDecorator: Coffee {
    
    private let coffee: Coffee
    
    func cost() -> Double {
        coffee.cost() + 0.5
    }
}

