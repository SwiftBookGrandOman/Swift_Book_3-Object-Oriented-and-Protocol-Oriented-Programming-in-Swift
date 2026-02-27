//: [Previous](@previous)

import Foundation

protocol Matchable {
    func isEqual(to other: Self) -> Bool
}
struct User: Matchable {
    let id: Int
    
    func isEqual(to other: User) -> Bool {
        return self.id == other.id
    }
}
