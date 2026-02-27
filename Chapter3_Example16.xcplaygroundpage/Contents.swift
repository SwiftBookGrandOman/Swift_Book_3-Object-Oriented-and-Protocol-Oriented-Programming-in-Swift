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
