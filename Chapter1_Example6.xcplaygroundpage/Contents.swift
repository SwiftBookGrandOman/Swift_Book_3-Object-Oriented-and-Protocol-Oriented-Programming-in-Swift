//: [Previous](@previous)

import Foundation

class AccessController {
    private(set) var isLocked = true

    func unlock() {
        isLocked = false
    }

    func lock() {
        isLocked = true
    }
}
struct Position {
    var x: Int
    var y: Int

    mutating func moveRight() {
        x += 1
    }
}
class Device {
    let id = UUID()
}

