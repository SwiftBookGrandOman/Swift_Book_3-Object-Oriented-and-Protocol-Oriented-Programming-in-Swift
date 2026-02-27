//: [Previous](@previous)

import Foundation

// Step 1
protocol Storable {
    associatedtype ID: Equatable
    
    var id: ID { get }
    
    func isEqual(to other: Self) -> Bool
}
//Step 2
struct User: Storable {
    let id: Int
    let name: String
    
    func isEqual(to other: User) -> Bool {
        return self.id == other.id
    }
}

struct Product: Storable {
    let id: String
    let price: Double
    
    func isEqual(to other: Product) -> Bool {
        return self.id == other.id
    }
}
// Step 3
protocol Repository {
    associatedtype Item: Storable
    
    mutating func add(_ item: Item)
    func get(by id: Item.ID) -> Item?
    func getAll() -> [Item]
}
//Step 4
struct InMemoryRepository<T: Storable>: Repository {
    
    private var items: [T] = []
    
    mutating func add(_ item: T) {
        items.append(item)
    }
    
    func get(by id: T.ID) -> T? {
        return items.first { $0.id == id }
    }
    
    func getAll() -> [T] {
        return items
    }
}
//Step 6
extension InMemoryRepository where T.ID: Comparable {
    
    func sortedByID() -> [T] {
        return items.sorted { $0.id < $1.id }
    }
}
//Step 6
struct RepositoryService<R: Repository> {
    
    var repository: R
    
    func printAll() {
        for item in repository.getAll() {
            print(item)
        }
    }
}
//Step 7
struct AnyRepository<Item: Storable>: Repository {
    
    private let _add: (Item) -> Void
    private let _get: (Item.ID) -> Item?
    private let _getAll: () -> [Item]
    
    init<R: Repository>(_ repository: R) where R.Item == Item {
        var repo = repository
        
        _add = { item in
            repo.add(item)
        }
        
        _get = { id in
            repo.get(by: id)
        }
        
        _getAll = {
            repo.getAll()
        }
    }
    
    mutating func add(_ item: Item) {
        _add(item)
    }
    
    func get(by id: Item.ID) -> Item? {
        return _get(id)
    }
    
    func getAll() -> [Item] {
        return _getAll()
    }
}
//Final Testing Section
// User Repository
var userRepo = InMemoryRepository<User>()
userRepo.add(User(id: 1, name: "Imen"))
userRepo.add(User(id: 2, name: "Ali"))

print(userRepo.get(by: 1) ?? "Not found")

// Product Repository
var productRepo = InMemoryRepository<Product>()
productRepo.add(Product(id: "I1", price: 10.5))
productRepo.add(Product(id: "A2", price: 20.0))

print(productRepo.get(by: "I1") ?? "Not found")

// Type Erasure Example
var erasedRepo = AnyRepository(userRepo)
print(erasedRepo.getAll())

