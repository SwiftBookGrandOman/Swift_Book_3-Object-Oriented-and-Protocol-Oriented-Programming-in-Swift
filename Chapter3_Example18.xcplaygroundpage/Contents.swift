//: [Previous](@previous)

import Foundation

protocol Loggable {
    func log(message: String)
}

extension Loggable {
    func log(message: String) {
        print("Log: \(message)")
    }
}
struct PaymentService: Loggable { }

let service = PaymentService()
service.log(message: "Payment initiated.")

protocol Payable {
    func processPayment(amount: Double)
}

func handleTransaction(_ service: Payable & Loggable) {
    service.processPayment(amount: 100)
    service.log(message: "Transaction complete.")
}
