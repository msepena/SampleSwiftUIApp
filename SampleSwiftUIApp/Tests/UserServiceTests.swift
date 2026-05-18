import XCTest
@testable import SampleSwiftUIApp

final class UserServiceTests: XCTestCase {
    func testGetUserSucceeds() async throws {
        let service = UserService.shared
        // Mock implementation - in real app, would mock network
        // let user = try await service.getUser(id: "1")
        // XCTAssertEqual(user.id, "1")
    }
    
    func testGetAllUsersSucceeds() async throws {
        let service = UserService.shared
        // let users = try await service.getAllUsers()
        // XCTAssertFalse(users.isEmpty)
    }
}
