//
//  BoardView.swift
//  NumberPuzzle
//

import SwiftUI

/// Draws the board and turns touches into tile taps and swipes.
struct BoardView: View {
    let board: PuzzleBoard
    let theme: AppTheme
    let onTap: (Int) -> Void
    let onSwipe: (SlideDirection) -> Void

    private let spacing: CGFloat = 6
    private let padding: CGFloat = 10

    var body: some View {
        GeometryReader { proxy in
            let tileSide = tileSide(boardSide: proxy.size.width)

            ZStack(alignment: .topLeading) {
                ForEach(tiles) { tile in
                    PuzzleTileView(
                        number: tile.number,
                        tileCount: board.tileCount,
                        sideLength: tileSide,
                        theme: theme
                    )
                    .onTapGesture { onTap(tile.index) }
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                    .accessibilityValue("Row \(tile.index / board.size + 1), column \(tile.index % board.size + 1)")
                    .accessibilityIdentifier("tile-\(tile.number)")
                    .offset(offset(for: tile.index, tileSide: tileSide))
                }
            }
            .frame(width: proxy.size.width, height: proxy.size.height, alignment: .topLeading)
        }
        .aspectRatio(1, contentMode: .fit)
        .background(.black.opacity(0.3), in: .rect(cornerRadius: 26))
        .contentShape(.rect)
        .gesture(swipeGesture)
    }

    // MARK: - Layout

    /// A numbered tile and where it currently sits. Identity follows the number so moves animate.
    private struct Tile: Identifiable {
        let number: Int
        let index: Int
        var id: Int { number }
    }

    private var tiles: [Tile] {
        board.cells.enumerated()
            .filter { $0.element != PuzzleBoard.blank }
            .map { Tile(number: $0.element, index: $0.offset) }
            .sorted { $0.number < $1.number }
    }

    private func tileSide(boardSide: CGFloat) -> CGFloat {
        let gaps = spacing * CGFloat(board.size - 1) + padding * 2
        return max(0, (boardSide - gaps) / CGFloat(board.size))
    }

    private func offset(for index: Int, tileSide: CGFloat) -> CGSize {
        let step = tileSide + spacing
        return CGSize(
            width: padding + CGFloat(index % board.size) * step,
            height: padding + CGFloat(index / board.size) * step
        )
    }

    // MARK: - Gestures

    private var swipeGesture: some Gesture {
        DragGesture(minimumDistance: 16)
            .onEnded { value in
                let (x, y) = (value.translation.width, value.translation.height)
                if abs(x) > abs(y) {
                    onSwipe(x > 0 ? .right : .left)
                } else {
                    onSwipe(y > 0 ? .down : .up)
                }
            }
    }
}
