import Foundation

struct User: Identifiable, Codable {
    let id: String
    let name: String
    let email: String
    let profileImageURL: URL?
    
    enum CodingKeys: String, CodingKey {
        case id
        case name
        case email
        case profileImageURL = "profile_image_url"
    }
}

extension User {
    static let preview = User(
        id: "1",
        name: "Jane Doe",
        email: "jane@example.com",
        profileImageURL: nil
    )
}
