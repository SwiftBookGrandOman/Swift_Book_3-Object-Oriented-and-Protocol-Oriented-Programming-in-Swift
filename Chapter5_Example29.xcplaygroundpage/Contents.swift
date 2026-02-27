//: [Previous](@previous)

import Foundation

class Observable {
    
    var onChange: (() -> Void)?
    
    var value: Int = 0 {
        didSet {
            onChange?()
        }
    }
}

