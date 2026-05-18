import Foundation

enum AppError: LocalizedError {
    case networkError(String)
    case decodingError(String)
    case notFound
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .networkError(let message):
            return "Network Error: \(message)"
        case .decodingError(let message):
            return "Decoding Error: \(message)"
        case .notFound:
            return "Resource not found"
        case .unknown:
            return "An unknown error occurred"
        }
    }
    
    init(_ error: Error) {
        if let urlError = error as? URLError {
            self = .networkError(urlError.localizedDescription)
        } else if let decodingError = error as? DecodingError {
            self = .decodingError(decodingError.localizedDescription)
        } else {
            self = .unknown
        }
    }
}
