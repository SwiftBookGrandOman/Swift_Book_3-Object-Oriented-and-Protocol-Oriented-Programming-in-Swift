import Foundation

// ======================================================
// MARK: - 1️⃣ DOMAIN LAYER
// ======================================================

protocol IdentifiableEntity {
    var id: UUID { get }
}

struct EnergyDevice: IdentifiableEntity {
    let id: UUID
    var name: String
    var currentConsumption: Double
    
    init(id: UUID = UUID(), name: String, currentConsumption: Double) {
        self.id = id
        self.name = name
        self.currentConsumption = currentConsumption
    }
}

struct EnergyTask: IdentifiableEntity {
    let id: UUID
    var title: String
    var isCompleted: Bool
    
    init(id: UUID = UUID(), title: String, isCompleted: Bool = false) {
        self.id = id
        self.title = title
        self.isCompleted = isCompleted
    }
}


// ======================================================
// MARK: - 2️⃣ REPOSITORY ABSTRACTION
// ======================================================

protocol Repository {
    associatedtype Entity: IdentifiableEntity
    func add(_ entity: Entity)
    func getAll() -> [Entity]
    func update(_ entity: Entity)
    func delete(id: UUID)
}


// ======================================================
// MARK: - 3️⃣ INFRASTRUCTURE LAYER
// ======================================================

final class InMemoryRepository<T: IdentifiableEntity>: Repository {
    
    private var storage: [T] = []
    
    func add(_ entity: T) {
        storage.append(entity)
    }
    
    func getAll() -> [T] {
        storage
    }
    
    func update(_ entity: T) {
        if let index = storage.firstIndex(where: { $0.id == entity.id }) {
            storage[index] = entity
        }
    }
    
    func delete(id: UUID) {
        storage.removeAll { $0.id == id }
    }
}


// ======================================================
// MARK: - 4️⃣ SERVICE LAYER (Generic Services)
// ======================================================

final class EnergyManager<R: Repository> where R.Entity == EnergyDevice {
    
    private let repository: R
    
    init(repository: R) {
        self.repository = repository
    }
    
    func registerDevice(name: String, consumption: Double) {
        let device = EnergyDevice(name: name, currentConsumption: consumption)
        repository.add(device)
    }
    
    func totalConsumption() -> Double {
        repository.getAll()
            .map { $0.currentConsumption }
            .reduce(0, +)
    }
    
    func listDevices() -> [EnergyDevice] {
        repository.getAll()
    }
    
    func updateConsumption(for id: UUID, newValue: Double) {
        guard var device = repository.getAll().first(where: { $0.id == id }) else { return }
        device.currentConsumption = newValue
        repository.update(device)
    }
}

final class TaskManager<R: Repository> where R.Entity == EnergyTask {
    
    private let repository: R
    
    init(repository: R) {
        self.repository = repository
    }
    
    func createTask(title: String) {
        let task = EnergyTask(title: title)
        repository.add(task)
    }
    
    func completeTask(id: UUID) {
        guard var task = repository.getAll().first(where: { $0.id == id }) else { return }
        task.isCompleted = true
        repository.update(task)
    }
    
    func pendingTasks() -> [EnergyTask] {
        repository.getAll().filter { !$0.isCompleted }
    }
    
    func listTasks() -> [EnergyTask] {
        repository.getAll()
    }
}


// ======================================================
// MARK: - 5️⃣ MOCK REPOSITORY (Testing)
// ======================================================

final class MockRepository<T: IdentifiableEntity>: Repository {
    
    var storage: [T] = []
    
    func add(_ entity: T) {
        storage.append(entity)
    }
    
    func getAll() -> [T] {
        storage
    }
    
    func update(_ entity: T) {
        if let index = storage.firstIndex(where: { $0.id == entity.id }) {
            storage[index] = entity
        }
    }
    
    func delete(id: UUID) {
        storage.removeAll { $0.id == id }
    }
}


// ======================================================
// MARK: - 6️⃣ APPLICATION COMPOSITION
// ======================================================

// Concrete repositories
let deviceRepository = InMemoryRepository<EnergyDevice>()
let taskRepository = InMemoryRepository<EnergyTask>()

// Inject dependencies
let energyManager = EnergyManager(repository: deviceRepository)
let taskManager = TaskManager(repository: taskRepository)


// ======================================================
// MARK: - 7️⃣ EXECUTION
// ======================================================

energyManager.registerDevice(name: "Smart Meter - Kitchen", consumption: 120.5)
energyManager.registerDevice(name: "Solar Panel", consumption: 45.2)

print("Total Consumption:",
      energyManager.totalConsumption())

taskManager.createTask(title: "Inspect solar inverter")
taskManager.createTask(title: "Replace battery module")

let tasks = taskManager.listTasks()

if let first = tasks.first {
    taskManager.completeTask(id: first.id)
}

print("Pending Tasks:",
      taskManager.pendingTasks().map { $0.title })
