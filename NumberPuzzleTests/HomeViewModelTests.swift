//
//  HomeViewModelTests.swift
//  NumberPuzzleTests
//

import Foundation
import Testing
@testable import NumberPuzzle

@MainActor
struct HomeViewModelTests {
    @Test func themeChoiceIsSaved() {
        let storage = InMemoryGameStorage()
        HomeViewModel(storage: storage).theme = .ocean
        #expect(HomeViewModel(storage: storage).theme == .ocean)
    }

    @Test func refreshPicksUpNewRecords() {
        let storage = InMemoryGameStorage()
        let viewModel = HomeViewModel(storage: storage)
        #expect(viewModel.records.isEmpty)

        let record = GameRecord(GameResult(time: 42, moves: 80))
        storage.save(record, for: .hard)
        viewModel.refreshRecords()
        #expect(viewModel.records == [.hard: record])
    }
}
