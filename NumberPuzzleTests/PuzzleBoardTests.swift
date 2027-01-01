//
//  PuzzleBoardTests.swift
//  NumberPuzzleTests
//

import Testing
@testable import NumberPuzzle

struct PuzzleBoardTests {
    @Test func newBoardIsSolved() {
        let board = PuzzleBoard(size: 3)
        #expect(board.cells == [1, 2, 3, 4, 5, 6, 7, 8, 0])
        #expect(board.isSolved)
        #expect(board.placedTileCount == board.tileCount)
    }

    @Test func rejectsInvalidLayouts() {
        #expect(PuzzleBoard(size: 2, cells: [1, 2, 3]) == nil)
        #expect(PuzzleBoard(size: 2, cells: [1, 1, 2, 0]) == nil)
    }

    @Test func slidesNeighbouringTile() {
        var board = PuzzleBoard(size: 3)
        board.slideTile(at: 7)
        #expect(board.cells == [1, 2, 3, 4, 5, 6, 7, 0, 8])
    }

    @Test func slidesWholeRowAndColumn() {
        var board = PuzzleBoard(size: 3)
        board.slideTile(at: 6)
        #expect(board.cells == [1, 2, 3, 4, 5, 6, 0, 7, 8])
        board.slideTile(at: 0)
        #expect(board.cells == [0, 2, 3, 1, 5, 6, 4, 7, 8])
    }

    @Test(arguments: [0, 4, 8, -1, 9])
    func ignoresIllegalTaps(index: Int) {
        var board = PuzzleBoard(size: 3)
        let didMove = board.slideTile(at: index)
        #expect(!didMove)
        #expect(board.isSolved)
    }

    @Test func swipesRespectBoardEdges() {
        var board = PuzzleBoard(size: 3)
        let didMoveUp = board.slide(.up)
        let didMoveLeft = board.slide(.left)
        #expect(!didMoveUp)
        #expect(!didMoveLeft)
        #expect(board.isSolved)
        board.slide(.down)
        board.slide(.right)
        #expect(board.cells == [1, 2, 3, 4, 0, 5, 7, 8, 6])
    }

    @Test(arguments: Difficulty.allCases)
    func shuffledBoardsAreSolvableAndUnsolved(difficulty: Difficulty) {
        for _ in 0..<200 {
            let board = PuzzleBoard.shuffled(size: difficulty.gridSize)
            #expect(board.isSolvable)
            #expect(!board.isSolved)
            #expect(board.cells.sorted() == Array(0...difficulty.tileCount))
        }
    }

    /// Legal moves can never make a board unsolvable, wherever the blank ends up.
    @Test(arguments: Difficulty.allCases)
    func legalMovesKeepBoardSolvable(difficulty: Difficulty) throws {
        var board = PuzzleBoard(size: difficulty.gridSize)
        for _ in 0..<500 {
            board.slide(try #require(SlideDirection.allCases.randomElement()))
            #expect(board.isSolvable)
        }
    }

    @Test func detectsUnsolvableBoards() throws {
        let odd = try #require(PuzzleBoard(size: 3, cells: [2, 1, 3, 4, 5, 6, 7, 8, 0]))
        let even = try #require(PuzzleBoard(size: 4, cells: Array(1...13) + [15, 14, 0]))
        #expect(!odd.isSolvable)
        #expect(!even.isSolvable)
    }
}
