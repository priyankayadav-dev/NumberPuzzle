//
//  TestDoubles.swift
//  NumberPuzzleTests
//

import Foundation
@testable import NumberPuzzle

@MainActor
final class InMemoryGameStorage: GameStorage {
    var theme: AppTheme = .rainbow
    private var records: [Difficulty: GameRecord] = [:]

    func record(for difficulty: Difficulty) -> GameRecord? { records[difficulty] }
    func save(_ record: GameRecord, for difficulty: Difficulty) { records[difficulty] = record }
}

/// A clock that only moves when a test tells it to.
@MainActor
final class TestClock {
    private(set) var now = Date(timeIntervalSinceReferenceDate: 0)

    func advance(by seconds: TimeInterval) { now += seconds }
}
