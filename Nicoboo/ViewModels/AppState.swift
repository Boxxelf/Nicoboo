import Combine
import Foundation

final class AppState: ObservableObject {
    @Published var userProfile: UserProfile? {
        didSet { persistProfile() }
    }

    private let storage = UserDefaults.standard

    init() {
        userProfile = loadProfile()
    }

    func updateProfile(_ profile: UserProfile) {
        userProfile = profile
    }

    private func persistProfile() {
        guard let userProfile else {
            storage.removeObject(forKey: UserProfile.storageKey)
            return
        }

        if let encoded = try? JSONEncoder().encode(userProfile) {
            storage.set(encoded, forKey: UserProfile.storageKey)
        }
    }

    private func loadProfile() -> UserProfile? {
        guard let data = storage.data(forKey: UserProfile.storageKey) else {
            return nil
        }

        return try? JSONDecoder().decode(UserProfile.self, from: data)
    }
}
