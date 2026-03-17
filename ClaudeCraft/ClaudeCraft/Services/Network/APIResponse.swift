import Foundation

/// Generic API response wrapper
struct APIResponse<T: Codable>: Codable {
    let code: Int?
    let message: String?
    let data: T?

    var isSuccess: Bool {
        return code == 0 || code == 200
    }
}

/// Paginated response wrapper
struct PaginatedResponse<T: Codable>: Codable {
    let items: [T]?
    let page: Int?
    let pageSize: Int?
    let totalCount: Int?
    let hasMore: Bool?

    var isEmpty: Bool {
        return items?.isEmpty ?? true
    }
}

/// Error response
struct APIError: Codable, Error {
    let code: Int?
    let message: String?

    var localizedDescription: String {
        return message ?? "Unknown error"
    }
}

/// Network error enum
enum NetworkError: Error, LocalizedError {
    case noInternet
    case timeout
    case serverError(Int)
    case decodingError
    case unknown(Error)

    var errorDescription: String? {
        switch self {
        case .noInternet:
            return "No internet connection"
        case .timeout:
            return "Request timeout"
        case .serverError(let code):
            return "Server error: \(code)"
        case .decodingError:
            return "Failed to decode response"
        case .unknown(let error):
            return error.localizedDescription
        }
    }
}
