//: [Previous](@previous)

import Foundation

class NetworkService {
    var completion: (() -> Void)?
    func fetchData() {
        completion = {
            print("Data received")}}
    deinit {
        print("NetworkService deallocated")}}
// Corrected Version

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


// Buggy Code
/*class ViewController {
    var networkService = NetworkService()
    func loadView() {
        networkService.fetchData()
        
        networkService.completion = {
            print("Updating UI")
            print(self)}}
    deinit {
        print("ViewController deallocated")
    }
}*/
//Test Code
var controller: ViewController? = ViewController()
controller?.loadView()
controller = nil

// Step 4:
class User {
    var profile: Profile?
    deinit {
        print("User deallocated")
    }
}

class Profile {
    weak var user: User?
    
    deinit {
        print("Profile deallocated")
    }
}

// Test code
var user: User? = User()
var profile: Profile? = Profile()
user?.profile = profile
profile?.user = user
user = nil
profile = nil
//

