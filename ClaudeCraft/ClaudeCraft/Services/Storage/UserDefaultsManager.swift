import Foundation

final class UserDefaultsManager {
    // MARK: - Singleton

    static let shared = UserDefaultsManager()

    // MARK: - Properties

    private let defaults = UserDefaults.standard

    // MARK: - Keys

    private enum Keys {
        static let accessToken = "accessToken"
        static let refreshToken = "refreshToken"
        static let userId = "userId"
        static let userName = "userName"
        static let isFirstLaunch = "isFirstLaunch"
        static let lastSyncDate = "lastSyncDate"
    }

    // MARK: - Initialization

    private init() {}

    // MARK: - Token

    var accessToken: String? {
        get { defaults.string(forKey: Keys.accessToken) }
        set { defaults.set(newValue, forKey: Keys.accessToken) }
    }

    var refreshToken: String? {
        get { defaults.string(forKey: Keys.refreshToken) }
        set { defaults.set(newValue, forKey: Keys.refreshToken) }
    }

    // MARK: - User Info

    var userId: String? {
        get { defaults.string(forKey: Keys.userId) }
        set { defaults.set(newValue, forKey: Keys.userId) }
    }

    var userName: String? {
        get { defaults.string(forKey: Keys.userName) }
        set { defaults.set(newValue, forKey: Keys.userName) }
    }

    // MARK: - App State

    var isFirstLaunch: Bool {
        get { !defaults.bool(forKey: Keys.isFirstLaunch) }
        set { defaults.set(!newValue, forKey: Keys.isFirstLaunch) }
    }

    var lastSyncDate: Date? {
        get { defaults.object(forKey: Keys.lastSyncDate) as? Date }
        set { defaults.set(newValue, forKey: Keys.lastSyncDate) }
    }

    // MARK: - Helper Methods

    func set<T: Encodable>(_ value: T, forKey key: String) {
        if let data = try? JSONEncoder().encode(value) {
            defaults.set(data, forKey: key)
        }
    }

    func get<T: Decodable>(_ type: T.Type, forKey key: String) -> T? {
        guard let data = defaults.data(forKey: key) else { return nil }
        return try? JSONDecoder().decode(type, from: data)
    }

    func remove(forKey key: String) {
        defaults.removeObject(forKey: key)
    }

    func clearAll() {
        let domain = Bundle.main.bundleIdentifier!
        defaults.removePersistentDomain(forName: domain)
        defaults.synchronize()
    }

    func clearUserData() {
        accessToken = nil
        refreshToken = nil
        userId = nil
        userName = nil
    }

    // MARK: - Authentication Check

    var isLoggedIn: Bool {
        return accessToken != nil
    }
}
