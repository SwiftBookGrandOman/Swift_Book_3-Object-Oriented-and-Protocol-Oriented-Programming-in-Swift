//: [Previous](@previous)

import Foundation

//Traditional OOP
// class BaseLogger {}
// class FileLogger: BaseLogger {}

//POP
protocol Logger {
    func log(_ message: String)
}
struct FileLogger: Logger {
    func log(_ message: String) {
        print("File: \(message)")
    }
}


