import Foundation
import Combine
import Moya
import Alamofire

final class NetworkService {
    // MARK: - Singleton

    static let shared = NetworkService()

    // MARK: - Properties

    private let provider: MoyaProvider<APIRouter>
    private let decoder: JSONDecoder

    // MARK: - Initialization

    private init() {
        // Configure plugins
        let plugins: [PluginType] = [
            NetworkLoggerPlugin(configuration: .init(logOptions: .verbose))
        ]

        // Configure session
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 30
        configuration.timeoutIntervalForResource = 60
        let session = Session(configuration: configuration)

        provider = MoyaProvider<APIRouter>(session: session, plugins: plugins)

        decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        decoder.dateDecodingStrategy = .iso8601
    }

    // MARK: - Public Methods

    /// Request with generic response type
    func request<T: Codable>(
        _ target: APIRouter,
        type: T.Type
    ) -> AnyPublisher<T, NetworkError> {
        
    }

    /// Request with APIResponse wrapper
    func requestWithResponse<T: Codable>(
        _ target: APIRouter,
        type: T.Type
    ) -> AnyPublisher<APIResponse<T>, NetworkError> {
        return request(target, type: APIResponse<T>.self)
    }

    /// Request with PaginatedResponse wrapper
    func requestPaginated<T: Codable>(
        _ target: APIRouter,
        type: T.Type,
        page: Int,
        pageSize: Int = 20
    ) -> AnyPublisher<PaginatedResponse<T>, NetworkError> {
        return request(target, type: PaginatedResponse<T>.self)
    }

    /// Upload file
    func upload(
        _ target: APIRouter,
        data: Data,
        fileName: String,
        mimeType: String
    ) -> AnyPublisher<String, NetworkError> {
        // Implementation for file upload
       
    }

    /// Download file
    func download(_ target: APIRouter) -> AnyPublisher<URL, NetworkError> {
        // Implementation for file download
       
    }
}
