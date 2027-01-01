//
//  BoardPreview.swift
//  NumberPuzzle
//

import SwiftUI

/// A small solved board showing the chosen size and theme.
struct BoardPreview: View {
    let size: Int
    let theme: AppTheme

    private let sideLength: CGFloat = 176
    private let spacing: CGFloat = 5

    var body: some View {
        let tileSide = (sideLength - spacing * CGFloat(size - 1)) / CGFloat(size)
        let tileCount = size * size - 1

        Grid(horizontalSpacing: spacing, verticalSpacing: spacing) {
            ForEach(0..<size, id: \.self) { row in
                GridRow {
                    ForEach(0..<size, id: \.self) { column in
                        let number = row * size + column + 1
                        if number <= tileCount {
                            PuzzleTileView(
                                number: number,
                                tileCount: tileCount,
                                sideLength: tileSide,
                                theme: theme
                            )
                        } else {
                            Color.clear.frame(width: tileSide, height: tileSide)
                        }
                    }
                }
            }
        }
        .frame(width: sideLength, height: sideLength)
        .accessibilityHidden(true)
    }
}
