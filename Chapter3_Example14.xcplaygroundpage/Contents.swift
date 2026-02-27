//: [Previous](@previous)

import Foundation

protocol Payable {
    func processPayment(amount: Double)
}

class CreditCardPayment: Payable {
    func processPayment(amount: Double) {
        print("Processing credit card payment of \(amount)")
    }
}
struct CashPayment: Payable {
    func processPayment(amount: Double) {
        print("Processing cash payment of \(amount)")
    }
}
