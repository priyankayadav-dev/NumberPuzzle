//
//  GameRecord.swift
//  NumberPuzzle
//

import Foundation

/// The outcome of one finished game.
nonisolated struct GameResult: Equatable {
    let time: TimeInterval
    let moves: Int
}

/// The player's best time and best move count for one difficulty.
/// The two may come from different games.
nonisolated struct GameRecord: Codable, Equatable {
    private(set) var bestTime: TimeInterval
    private(set) var bestMoves: Int

    init(_ result: GameResult) {
        bestTime = result.time
        bestMoves = result.moves
    }

    /// Returns a record that also takes `result` into account.
    func merging(_ result: GameResult) -> GameRecord {
        var record = self
        record.bestTime = min(bestTime, result.time)
        record.bestMoves = min(bestMoves, result.moves)
        return record
    }
}
