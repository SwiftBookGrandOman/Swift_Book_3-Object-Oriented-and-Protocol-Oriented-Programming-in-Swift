//: [Previous](@previous)

import Foundation
class NetworkManager {
    
    var completion: (() -> Void)?
    
    func fetchData() {
        completion = { [weak self] in
            guard let self = self else { return }
            print("Data received")
            print(self)
        }
    }
    
    deinit {
        print("NetworkManager deallocated")
    }
}
