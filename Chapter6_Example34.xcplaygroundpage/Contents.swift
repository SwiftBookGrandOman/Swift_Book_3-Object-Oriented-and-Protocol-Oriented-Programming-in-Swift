//: [Previous](@previous)

import Foundation

class NetworkManager {
    
    var completion: (() -> Void)?
    
    func fetchData() {
        completion = {
            print("Data received")
            print(self)
        }
    }
}



