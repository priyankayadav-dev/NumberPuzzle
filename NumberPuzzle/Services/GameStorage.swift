//
//  GameStorage.swift
//  NumberPuzzle
//

import Foundation

/// Persists the player's records and preferences.
protocol GameStorage: AnyObject {
    var theme: AppTheme { get set }

    func record(for difficulty: Difficulty) -> GameRecord?
    func save(_ record: GameRecord, for difficulty: Difficulty)
}

/// `GameStorage` backed by `UserDefaults`.
final class UserDefaultsGameStorage: GameStorage {
    private enum Key {
        static let theme = "theme"
        static func record(_ difficulty: Difficulty) -> String { "record.\(difficulty.rawValue)" }
    }

    private let defaults: UserDefaults

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    var theme: AppTheme {
        get { defaults.string(forKey: Key.theme).flatMap(AppTheme.init) ?? .rainbow }
        set { defaults.set(newValue.rawValue, forKey: Key.theme) }
    }

    func record(for difficulty: Difficulty) -> GameRecord? {
        guard let data = defaults.data(forKey: Key.record(difficulty)) else { return nil }
        return try? JSONDecoder().decode(GameRecord.self, from: data)
    }

    func save(_ record: GameRecord, for difficulty: Difficulty) {
        guard let data = try? JSONEncoder().encode(record) else { return }
        defaults.set(data, forKey: Key.record(difficulty))
    }
}
