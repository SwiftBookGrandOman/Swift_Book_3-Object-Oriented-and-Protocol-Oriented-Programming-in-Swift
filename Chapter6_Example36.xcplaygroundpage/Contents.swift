//: [Previous](@previous)

import Foundation
class NetworkService {
    
    var completion: (() -> Void)?
    
    func fetchData() {
        print("Fetching data...")
    }
    
    deinit {
        print("NetworkService deallocated")
    }
}

class ViewController {
    
    var networkService = NetworkService()
    
    func loadView() {
        networkService.fetchData()
        
        networkService.completion = {
            print("Updating UI")
            print(self)
        }
    }
    
    deinit {
        print("ViewController deallocated")
    }
}

