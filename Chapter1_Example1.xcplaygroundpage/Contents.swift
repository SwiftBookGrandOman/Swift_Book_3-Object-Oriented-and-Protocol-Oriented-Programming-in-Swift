//: [Previous](@previous)

import Foundation

class User {
    var name: String
    var email: String

    init(name: String, email: String) {
        self.name = name
        self.email = email
    }

    func displayInfo() {
        print("User: \(name), Email: \(email)")
    }
}
