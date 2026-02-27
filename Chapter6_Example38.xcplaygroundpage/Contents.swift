//: [Previous](@previous)

import Foundation

class Profile {
    weak var user: User?
    
    deinit {
        print("Profile deallocated")
    }
}
