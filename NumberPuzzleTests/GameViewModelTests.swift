//
//  GameViewModelTests.swift
//  NumberPuzzleTests
//

import Foundation
import Testing
@testable import NumberPuzzle

@MainActor
struct GameViewModelTests {
    private let storage = InMemoryGameStorage()
    private let clock = TestClock()

    /// Creates a game two moves away from solved: tap index 7, then index 8.
    private func makeViewModel() -> GameViewModel {
        GameViewModel(
            difficulty: .easy,
            storage: storage,
            makeBoard: { difficulty in
                var board = PuzzleBoard(size: difficulty.gridSize)
                board.slideTile(at: 6)
                return board
            },
            now: { [clock] in clock.now }
        )
    }

    private func solve(_ viewModel: GameViewModel, seconds: TimeInterval) {
        viewModel.tapTile(at: 7)
        clock.advance(by: seconds)
        viewModel.tapTile(at: 8)
    }

    @Test func clockStartsOnFirstMove() {
        let viewModel = makeViewModel()
        clock.advance(by: 30)
        viewModel.tick()
        #expect(viewModel.phase == .ready)
        #expect(viewModel.elapsedTime == 0)

        viewModel.tapTile(at: 7)
        clock.advance(by: 5)
        viewModel.tick()
        #expect(viewModel.phase == .playing)
        #expect(viewModel.elapsedTime == 5)
    }

    @Test func illegalMovesAreNotCounted() {
        let viewModel = makeViewModel()
        viewModel.tapTile(at: 1)
        #expect(viewModel.moves == 0)
        #expect(viewModel.phase == .ready)
    }

    @Test func pausedTimeIsNotCountedAndBoardIsLocked() {
        let viewModel = makeViewModel()
        viewModel.tapTile(at: 7)
        clock.advance(by: 4)
        viewModel.pause()
        clock.advance(by: 100)
        viewModel.tapTile(at: 8)
        #expect(viewModel.phase == .paused)
        #expect(viewModel.moves == 1)

        viewModel.resume()
        clock.advance(by: 3)
        viewModel.tick()
        #expect(viewModel.elapsedTime == 7)
    }

    @Test func solvingSavesRecord() {
        let viewModel = makeViewModel()
        solve(viewModel, seconds: 12)

        #expect(viewModel.phase == .solved)
        #expect(viewModel.progress == 1)
        #expect(viewModel.isNewRecord)
        #expect(storage.record(for: .easy) == GameRecord(GameResult(time: 12, moves: 2)))
        #expect(storage.record(for: .medium) == nil)
    }

    @Test func slowerGameKeepsExistingRecord() {
        let best = GameRecord(GameResult(time: 5, moves: 2))
        storage.save(best, for: .easy)

        let viewModel = makeViewModel()
        solve(viewModel, seconds: 60)

        #expect(!viewModel.isNewRecord)
        #expect(storage.record(for: .easy) == best)
    }

    @Test func newGameResetsEverything() {
        let viewModel = makeViewModel()
        solve(viewModel, seconds: 12)
        viewModel.startNewGame()

        #expect(viewModel.phase == .ready)
        #expect(viewModel.moves == 0)
        #expect(viewModel.elapsedTime == 0)
        #expect(!viewModel.isNewRecord)
        #expect(!viewModel.board.isSolved)
    }
}
