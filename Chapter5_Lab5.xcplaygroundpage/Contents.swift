//: [Previous](@previous)

import Foundation
// Step 1
protocol LogStrategy {
    func log(message: String)
}
//Step 2: Strategy 1- Console Logger
struct ConsoleLogger: LogStrategy {
    func log(message: String) {
        print("Console Log:", message)
    }
}
//Step 2: Strategy 2- File Logger (Simulated)
struct FileLogger: LogStrategy {
    func log(message: String) {
        print("Writing to file:", message)
    }
}

// Step 2: Strategy 3 – Remote Logger (Simulated)
struct RemoteLogger: LogStrategy {
    func log(message: String) {
        print("Sending to remote server:", message)
    }
}
// Step 3
class Logger {
    
    private var strategy: LogStrategy
    
    init(strategy: LogStrategy) {
        self.strategy = strategy
    }
    
    func setStrategy(_ strategy: LogStrategy) {
        self.strategy = strategy
    }
    
    func log(_ message: String) {
        strategy.log(message: message)
    }
}
//Step 4: Using the System
let logger = Logger(strategy: ConsoleLogger())

logger.log("Application started")

logger.setStrategy(FileLogger())
logger.log("Saving user preferences")

logger.setStrategy(RemoteLogger())
logger.log("Critical error occurred")

//Step 5: Extend with Log Levels (Advanced Improvement)
enum LogLevel {
    case info
    case warning
    case error
}
//Update protocol
protocol LogStrategy {
    func log(message: String, level: LogLevel)
}
//Update Console Logger
struct ConsoleLogger: LogStrategy {
    func log(message: String, level: LogLevel) {
        print("[\(level)] Console:", message)
    }
}
//Update Logger Context
class Logger {
    
    private var strategy: LogStrategy
    
    init(strategy: LogStrategy) {
        self.strategy = strategy
    }
    
    func setStrategy(_ strategy: LogStrategy) {
        self.strategy = strategy
    }
    
    func log(_ message: String, level: LogLevel) {
        strategy.log(message: message, level: level)
    }
}
//Usage
let logger = Logger(strategy: ConsoleLogger())
logger.log("System ready", level: .info)
logger.log("Low memory warning", level: .warning)
logger.log("Fatal crash", level: .error)

