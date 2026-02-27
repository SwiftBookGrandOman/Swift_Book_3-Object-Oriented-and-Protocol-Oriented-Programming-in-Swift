//: [Previous](@previous)

import Foundation
struct Settings {
    var volume: Int
}
var s1 = Settings(volume: 5)
var s2 = s1
s2.volume = 10
// s1 remains unchanged

