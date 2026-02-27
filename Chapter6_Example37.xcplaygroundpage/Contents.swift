//: [Previous](@previous)

import Foundation

class ViewController {
    
    var networkService = NetworkService()
    
    func loadView() {
        networkService.fetchData()
        
        networkService.completion = { [weak self] in
            guard let self = self else { return }
            print("Updating UI")
            print(self)
        }
    }
    
    deinit {
        print("ViewController deallocated")
    }
}
