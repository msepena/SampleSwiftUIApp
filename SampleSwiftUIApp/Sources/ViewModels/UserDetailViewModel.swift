import Foundation

@MainActor
final class UserDetailViewModel: ObservableObject {
    @Published var user: User?
    @Published var isLoading = false
    @Published var error: AppError?
    
    private let userService = UserService.shared
    
    func loadUser(id: String) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            user = try await userService.getUser(id: id)
            error = nil
        } catch let err as AppError {
            error = err
        } catch {
            error = AppError(error)
        }
    }
}
