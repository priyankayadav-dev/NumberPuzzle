//
//  PuzzleBoard.swift
//  NumberPuzzle
//

import Foundation

/// The rules of the sliding puzzle, with no knowledge of UI, timing or scoring.
///
/// Cells are stored row by row. `PuzzleBoard.blank` marks the empty cell.
nonisolated struct PuzzleBoard: Equatable {
    static let blank = 0

    let size: Int
    private(set) var cells: [Int]

    /// Creates a solved board.
    init(size: Int) {
        precondition(size >= 2, "A puzzle needs at least a 2 × 2 grid")
        self.size = size
        self.cells = Self.solvedCells(size: size)
    }

    /// Creates a board from an explicit layout. Returns `nil` unless the layout
    /// contains the blank and every tile exactly once.
    init?(size: Int, cells: [Int]) {
        guard size >= 2, cells.sorted() == Array(0..<(size * size)) else { return nil }
        self.size = size
        self.cells = cells
    }

    // MARK: - State

    var tileCount: Int { cells.count - 1 }

    var isSolved: Bool { cells == Self.solvedCells(size: size) }

    /// How many tiles are already in their final position.
    var placedTileCount: Int {
        cells.indices.count { isTileInPlace(at: $0) }
    }

    /// Half of all layouts can never be solved; parity tells the two halves apart.
    var isSolvable: Bool {
        let tiles = cells.filter { $0 != Self.blank }
        var inversions = 0
        for i in tiles.indices {
            for j in tiles.indices where j > i && tiles[i] > tiles[j] {
                inversions += 1
            }
        }
        guard size.isMultiple(of: 2) else { return inversions.isMultiple(of: 2) }
        let blankRowFromBottom = size - 1 - blankIndex / size
        return (inversions + blankRowFromBottom).isMultiple(of: 2)
    }

    func isTileInPlace(at index: Int) -> Bool {
        cells[index] != Self.blank && cells[index] == index + 1
    }

    // MARK: - Moves

    /// Slides the tile at `index` towards the blank, pushing any tiles in between.
    /// - Returns: `false` if the tile does not share a row or column with the blank.
    @discardableResult
    mutating func slideTile(at index: Int) -> Bool {
        var blank = blankIndex
        guard cells.indices.contains(index), index != blank else { return false }

        let step: Int
        if index / size == blank / size {
            step = index < blank ? -1 : 1
        } else if index % size == blank % size {
            step = index < blank ? -size : size
        } else {
            return false
        }

        while blank != index {
            cells.swapAt(blank, blank + step)
            blank += step
        }
        return true
    }

    /// Moves the tile next to the blank in the given direction.
    /// - Returns: `false` if the blank is against that edge of the board.
    @discardableResult
    mutating func slide(_ direction: SlideDirection) -> Bool {
        let blank = blankIndex
        let row = blank / size
        let column = blank % size

        switch direction {
        case .up: return row < size - 1 && slideTile(at: blank + size)
        case .down: return row > 0 && slideTile(at: blank - size)
        case .left: return column < size - 1 && slideTile(at: blank + 1)
        case .right: return column > 0 && slideTile(at: blank - 1)
        }
    }

    // MARK: - Shuffling

    /// Returns a random board that is guaranteed to be solvable and not already solved.
    static func shuffled(size: Int, using generator: inout some RandomNumberGenerator) -> PuzzleBoard {
        var board = PuzzleBoard(size: size)
        repeat {
            board.cells.shuffle(using: &generator)
            if !board.isSolvable {
                board.swapFirstTwoTiles()
            }
        } while board.isSolved
        return board
    }

    static func shuffled(size: Int) -> PuzzleBoard {
        var generator = SystemRandomNumberGenerator()
        return shuffled(size: size, using: &generator)
    }

    // MARK: - Helpers

    private var blankIndex: Int {
        guard let index = cells.firstIndex(of: Self.blank) else {
            preconditionFailure("A board always contains a blank cell")
        }
        return index
    }

    /// Swapping any two tiles flips parity, turning an unsolvable layout into a solvable one.
    private mutating func swapFirstTwoTiles() {
        let tileIndices = cells.indices.filter { cells[$0] != Self.blank }
        cells.swapAt(tileIndices[0], tileIndices[1])
    }

    private static func solvedCells(size: Int) -> [Int] {
        Array(1..<(size * size)) + [blank]
    }
}
