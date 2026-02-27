//: [Previous](@previous)

import Foundation

protocol PaymentStrategy {
    func pay(amount: Double)
}
//Concrete strategies:
struct CreditCardPayment: PaymentStrategy {
    func pay(amount: Double) {
        print("Paid \(amount) using Credit Card")
    }
}

struct PayPalPayment: PaymentStrategy {
    func pay(amount: Double) {
        print("Paid \(amount) using PayPal")
    }
}
//Context:
struct PaymentProcessor {
    
    var strategy: PaymentStrategy
    
    func process(amount: Double) {
        strategy.pay(amount: amount)
    }
}

