//
//  Difficulty.swift
//  NumberPuzzle
//

import Foundation

/// The board sizes a player can choose from.
nonisolated enum Difficulty: String, CaseIterable, Identifiable, Codable {
    case easy
    case medium
    case hard

    var id: Self { self }

    /// Number of rows and columns on the board.
    var gridSize: Int {
        switch self {
        case .easy: 3
        case .medium: 4
        case .hard: 5
        }
    }

    var tileCount: Int { gridSize * gridSize - 1 }

    var title: String {
        switch self {
        case .easy: "Easy"
        case .medium: "Medium"
        case .hard: "Hard"
        }
    }

    var gridLabel: String { "\(gridSize) × \(gridSize)" }
}
