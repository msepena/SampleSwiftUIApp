import Foundation

@MainActor
final class ContentViewModel: ObservableObject {
    @Published var users: [User] = []
    @Published var isLoading = false
    @Published var error: AppError?
    
    private let userService = UserService.shared
    
    func loadUsers() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            users = try await userService.getAllUsers()
            error = nil
        } catch let err as AppError {
            error = err
        } catch {
            error = AppError(error)
        }
    }
    
    func addUser(name: String, email: String) async {
        do {
            let newUser = try await userService.createUser(name: name, email: email)
            users.append(newUser)
        } catch let err as AppError {
            error = err
        } catch {
            error = AppError(error)
        }
    }
}
