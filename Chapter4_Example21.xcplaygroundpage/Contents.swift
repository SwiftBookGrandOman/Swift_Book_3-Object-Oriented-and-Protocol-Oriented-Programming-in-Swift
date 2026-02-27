//: [Previous](@previous)

import Foundation

protocol Container {
    associatedtype Item
    mutating func add(item: Item)
}

func printContainer<C: Container>(_ container: C) {
    print(container)
}
func addTwoItems<C: Container>(_ container: inout C,
                               first: C.Item,
                               second: C.Item) {
    container.add(item: first)
    container.add(item: second)
}
