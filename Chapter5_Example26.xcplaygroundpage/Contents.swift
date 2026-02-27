//: [Previous](@previous)

import Foundation

// Legacy class:
class LegacyPrinter {
    func printText(_ text: String) {
        print("Legacy: \(text)")
    }
}
//New protocol:
protocol Printable {
    func printMessage(_ message: String)
}
//Adapter;
struct PrinterAdapter: Printable {
    
    private let legacyPrinter = LegacyPrinter()
    
    func printMessage(_ message: String) {
        legacyPrinter.printText(message)
    }
}

