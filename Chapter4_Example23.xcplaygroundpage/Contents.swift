//: [Previous](@previous)

import Foundation

protocol Container {
    associatedtype Item
    mutating func add(item: Item)
}
struct AnyContainer<Item>: Container {
    
    private let _add: (Item) -> Void
    
    init<C: Container>(_ container: C) where C.Item == Item {
        var mutableContainer = container
        _add = { item in
            mutableContainer.add(item: item)
        }
    }
    
    mutating func add(item: Item) {
        _add(item)
    }
}
var container: AnyContainer<Int>
