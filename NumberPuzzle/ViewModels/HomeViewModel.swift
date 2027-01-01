//
//  HomeViewModel.swift
//  NumberPuzzle
//

import Foundation
import Observation

@Observable
final class HomeViewModel {
    var selectedDifficulty: Difficulty = .easy

    var theme: AppTheme {
        didSet { storage.theme = theme }
    }

    private(set) var records: [Difficulty: GameRecord] = [:]

    @ObservationIgnored private let storage: GameStorage

    init(storage: GameStorage) {
        self.storage = storage
        self.theme = storage.theme
        refreshRecords()
    }

    /// Reloads best scores, for example after returning from a game.
    func refreshRecords() {
        records = Difficulty.allCases.reduce(into: [:]) { records, difficulty in
            records[difficulty] = storage.record(for: difficulty)
        }
    }
}
