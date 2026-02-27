//: [Previous](@previous)

import Foundation

protocol Container {
    associatedtype Item
    mutating func add(item: Item)
}
//Basic Constraint
func compare<T: Equatable>(_ a: T, _ b: T) -> Bool {
    return a == b
}
//Advanced Constraint with: where
func process<C: Container>(_ container: C)
where C.Item: Equatable {
    print("Items are comparable.")
}
