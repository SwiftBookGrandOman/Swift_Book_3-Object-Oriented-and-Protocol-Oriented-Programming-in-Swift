//: [Previous](@previous)

import Foundation
class UserSession {
    let token: String
    let expiration: Date

    init(token: String, expiration: Date) {
        self.token = token
        self.expiration = expiration
    }
}
class NetworkClient {
    var baseURL: String
    var timeout: Int

    init(baseURL: String, timeout: Int) {
        self.baseURL = baseURL
        self.timeout = timeout
    }

    convenience init(baseURL: String) {
        self.init(baseURL: baseURL, timeout: 60)
    }
}
