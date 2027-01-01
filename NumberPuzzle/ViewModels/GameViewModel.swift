//
//  GameViewModel.swift
//  NumberPuzzle
//

import Foundation
import Observation

@Observable
final class GameViewModel {
    enum Phase {
        /// The board is shuffled and the clock starts on the first move.
        case ready
        case playing
        case paused
        case solved
    }

    typealias BoardFactory = (Difficulty) -> PuzzleBoard

    let difficulty: Difficulty

    private(set) var board: PuzzleBoard
    private(set) var phase: Phase = .ready
    private(set) var moves = 0
    private(set) var elapsedTime: TimeInterval = 0
    private(set) var record: GameRecord?
    private(set) var isNewRecord = false

    @ObservationIgnored private let storage: GameStorage
    @ObservationIgnored private let makeBoard: BoardFactory
    @ObservationIgnored private let now: () -> Date

    /// Time collected before the clock was last resumed.
    @ObservationIgnored private var accumulatedTime: TimeInterval = 0
    @ObservationIgnored private var resumedAt: Date?

    init(
        difficulty: Difficulty,
        storage: GameStorage,
        makeBoard: @escaping BoardFactory = { PuzzleBoard.shuffled(size: $0.gridSize) },
        now: @escaping () -> Date = Date.init
    ) {
        self.difficulty = difficulty
        self.storage = storage
        self.makeBoard = makeBoard
        self.now = now
        self.board = makeBoard(difficulty)
        self.record = storage.record(for: difficulty)
    }

    // MARK: - Derived state

    /// Fraction of tiles in their final position, from 0 to 1.
    var progress: Double {
        Double(board.placedTileCount) / Double(board.tileCount)
    }

    var canPause: Bool { phase == .playing }

    // MARK: - Player actions

    func tapTile(at index: Int) {
        performMove { $0.slideTile(at: index) }
    }

    func swipe(_ direction: SlideDirection) {
        performMove { $0.slide(direction) }
    }

    func pause() {
        guard phase == .playing else { return }
        stopClock()
        phase = .paused
    }

    func resume() {
        guard phase == .paused else { return }
        startClock()
        phase = .playing
    }

    func startNewGame() {
        board = makeBoard(difficulty)
        phase = .ready
        moves = 0
        elapsedTime = 0
        accumulatedTime = 0
        resumedAt = nil
        isNewRecord = false
    }

    /// Refreshes `elapsedTime`. Called regularly by the view while a game is running.
    func tick() {
        guard let resumedAt else { return }
        elapsedTime = accumulatedTime + now().timeIntervalSince(resumedAt)
    }

    // MARK: - Helpers

    private func performMove(_ move: (inout PuzzleBoard) -> Bool) {
        guard phase == .ready || phase == .playing, move(&board) else { return }

        if phase == .ready {
            phase = .playing
            startClock()
        }
        moves += 1

        if board.isSolved {
            finishGame()
        }
    }

    private func finishGame() {
        stopClock()
        phase = .solved

        let result = GameResult(time: elapsedTime, moves: moves)
        let updated = record?.merging(result) ?? GameRecord(result)
        isNewRecord = updated != record
        record = updated
        storage.save(updated, for: difficulty)
    }

    private func startClock() {
        resumedAt = now()
    }

    private func stopClock() {
        tick()
        accumulatedTime = elapsedTime
        resumedAt = nil
    }
}
