import Foundation

@MainActor
final class UserService {
    static let shared = UserService()
    private let networkService = NetworkService.shared
    
    private init() {}
    
    /// Fetch user by ID
    func getUser(id: String) async throws -> User {
        let url = URL(string: "https://api.example.com/users/\(id)")!
        return try await networkService.fetch(from: url)
    }
    
    /// Fetch all users
    func getAllUsers() async throws -> [User] {
        let url = URL(string: "https://api.example.com/users")!
        return try await networkService.fetch(from: url)
    }
    
    /// Create new user
    func createUser(name: String, email: String) async throws -> User {
        let url = URL(string: "https://api.example.com/users")!
        let body: [String: String] = ["name": name, "email": email]
        return try await networkService.fetch(from: url, method: "POST", body: body)
    }
}
