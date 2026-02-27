//: [Previous](@previous)

import Foundation

final class ConfigurationManager {
    static let shared = ConfigurationManager()
    private init() {}
    var environment: String = "Production"
}

