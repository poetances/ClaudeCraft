import Foundation
import Moya
import Alamofire


enum APIRouter {
    // Define your API endpoints here
    // Example:
    // case getUser(id: Int)
    // case updateUser(id: Int, name: String)
    // case deleteUser(id: Int)
}

extension APIRouter: TargetType {
    var baseURL: URL {
        // Configure your base URL here
        guard let url = URL(string: "https://api.example.com") else {
            fatalError("Invalid base URL")
        }
        return url
    }

    var path: String {
        switch self {
        // Configure paths here
        // Example:
        // case .getUser(let id):
        //     return "/users/\(id)"
        default:
            return ""
        }
    }

    var method: Moya.Method {
        switch self {
        // Example:
        // case .getUser:
        //     return .get
        // case .updateUser:
        //     return .put
        // case .deleteUser:
        //     return .delete
        default:
            return .get
        }
    }

    var task: Moya.Task {
        switch self {
        // Configure task here
        // Example:
        // case .getUser:
        //     return .requestPlain
        // case .updateUser(let id, let name):
        //     return .requestParameters(
        //         parameters: ["id": id, "name": name],
        //         encoding: JSONEncoding.default
        //     )
        default:
            return .requestPlain
        }
    }

    var headers: [String: String]? {
        let headers: [String: String] = [
            "Content-Type": "application/json",
            "Accept": "application/json"
        ]

        // Add authentication headers if needed
        // if let token = UserDefaultsManager.shared.accessToken {
        //     headers["Authorization"] = "Bearer \(token)"
        // }

        return headers
    }

    var sampleData: Data {
        return Data()
    }
}
