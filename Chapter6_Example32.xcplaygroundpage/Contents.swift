//: [Previous](@previous)

import Foundation

// Strong References
var personA: Person? = Person(name: "Imen")
var personB = personA

// Weak References
class Apartment {
    weak var tenant: Person?
}

//Unowned References
class CreditCard {
    unowned let owner: Person
    
    init(owner: Person) {
        self.owner = owner
    }
}
