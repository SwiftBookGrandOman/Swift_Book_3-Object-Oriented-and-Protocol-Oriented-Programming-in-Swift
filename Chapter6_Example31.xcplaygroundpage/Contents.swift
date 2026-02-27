//: [Previous](@previous)

import Foundation
class Person {
    let name: String
    
    init(name: String) {
        self.name = name
        print("\(name) initialized")
    }
    
    deinit {
        print("\(name) deallocated")
    }
}
// Example usage:
var person1: Person? = Person(name: "Imen")
person1 = nil
