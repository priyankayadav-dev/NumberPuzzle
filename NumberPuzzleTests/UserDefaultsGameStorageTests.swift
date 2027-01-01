//
//  UserDefaultsGameStorageTests.swift
//  NumberPuzzleTests
//

import Foundation
import Testing
@testable import NumberPuzzle

@MainActor
struct UserDefaultsGameStorageTests {
    @Test func roundTripsRecordsAndTheme() throws {
        let suiteName = UUID().uuidString
        let defaults = try #require(UserDefaults(suiteName: suiteName))
        defer { defaults.removePersistentDomain(forName: suiteName) }

        let storage = UserDefaultsGameStorage(defaults: defaults)
        #expect(storage.theme == .rainbow)
        #expect(storage.record(for: .easy) == nil)

        let record = GameRecord(GameResult(time: 9.5, moves: 31))
        storage.save(record, for: .easy)
        storage.theme = .sunset

        let reloaded = UserDefaultsGameStorage(defaults: defaults)
        #expect(reloaded.record(for: .easy) == record)
        #expect(reloaded.theme == .sunset)
    }
}
