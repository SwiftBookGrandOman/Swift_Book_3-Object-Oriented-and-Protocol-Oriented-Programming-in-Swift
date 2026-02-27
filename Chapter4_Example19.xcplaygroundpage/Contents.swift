//: [Previous](@previous)

import Foundation

protocol Container {
    associatedtype Item
    mutating func add(item: Item)
}
// Integer Container
struct IntContainer: Container {
    var items: [Int] = []
    
    mutating func add(item: Int) {
        items.append(item)
    }
}
//String Container
struct StringContainer: Container {
    var items: [String] = []
    
    mutating func add(item: String) {
        items.append(item)
    }
}
