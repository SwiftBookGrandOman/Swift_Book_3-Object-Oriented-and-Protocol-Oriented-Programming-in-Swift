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
protocol Payable {
    func processPayment(amount: Double)
}


let service = PaymentService()
service.log(message: "Payment initiated.")

class SmartPayment: Payable, Loggable {
    func processPayment(amount: Double) {
        log(message: "Processing payment of \(amount)")
    }
}
func handleTransaction(_ service: Payable & Loggable) {
    service.processPayment(amount: 100)
    service.log(message: "Transaction complete.")
}
