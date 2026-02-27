//: [Previous](@previous)

import Foundation

protocol Notifiable {
    var recipient: String { get }
    func sendNotification(message: String)
}
struct EmailNotification: Notifiable {
    var recipient: String
    
    func sendNotification(message: String) {
        print("Sending email to \(recipient): \(message)")
    }
}
