
import Foundation

actor ProcessSessionConnection {
    private(set) var isConnected = false

    func connect() {
        isConnected = true
    }

    func disconnect() {
        isConnected = false
    }
}
